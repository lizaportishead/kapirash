// Лимит запросов считается в базе (таблица rate_hits, supabase/rate_limit.sql), поэтому общий для всех копий функции.
// Если база не ответила, запрос пропускаем: лучше лишний запрос, чем сломанная функция.
async function hit(key: string, limit: number, windowSec: number): Promise<boolean> {
  const k = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "";
  try {
    const r = await fetch(`${Deno.env.get("SUPABASE_URL")}/rest/v1/rpc/rate_check`, {
      method: "POST",
      signal: AbortSignal.timeout(3000),
      headers: { apikey: k, Authorization: `Bearer ${k}`, "content-type": "application/json" },
      body: JSON.stringify({ p_key: key, p_limit: limit, p_window_seconds: windowSec }),
    });
    if (!r.ok) {
      console.error("rate_check", r.status, (await r.text()).slice(0, 200));
      return true;
    }
    return (await r.json()) === true;
  } catch (e) {
    console.error("rate_check", e);
    return true;
  }
}

/** true, если запрос можно пропустить: perIp запросов с одного адреса и total со всех за windowSec секунд. */
async function allow(req: Request, name: string, perIp: number, windowSec: number, total: number): Promise<boolean> {
  const h = req.headers;
  const ip = (h.get("cf-connecting-ip") ?? h.get("x-forwarded-for")?.split(",")[0] ?? "unknown").trim();
  return (await hit(`${name}:ip:${ip}`, perIp, windowSec)) && (await hit(`${name}:all`, total, windowSec));
}

const tooMany = (cors: Record<string, string>) =>
  new Response(JSON.stringify({ error: "rate limit" }), {
    status: 429,
    headers: { ...cors, "Content-Type": "application/json", "Retry-After": "60" },
  });

// Синонимы сербского слова в том значении, в котором оно стоит в предложении:
// GET /functions/v1/synonyms?w=<начальная форма>&s=<предложение>&to=ru|en.
// Отвечает {"synonyms": [{"w": "...", "tr": "..."}]}. Ключ Google AI Studio лежит в секрете GEMINI_API_KEY.
const cors = { "Access-Control-Allow-Origin": "*", "Access-Control-Allow-Headers": "*" };
const json = (b: unknown, status = 200) =>
  new Response(JSON.stringify(b), { status, headers: { ...cors, "Content-Type": "application/json" } });

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response(null, { headers: cors });
  // Платный ключ Gemini: 20 запросов в минуту с адреса и 300 в минуту на всех.
  if (!(await allow(req, "synonyms", 20, 60, 300))) return tooMany(cors);
  const q = new URL(req.url).searchParams;
  const word = (q.get("w") ?? "").trim().slice(0, 60);
  const sentence = (q.get("s") ?? "").trim().slice(0, 500);
  const lang = q.get("to") === "en" ? "English" : "Russian";
  if (!word) return json({ error: "w required" }, 400);

  const r = await fetch(
    `https://generativelanguage.googleapis.com/v1beta/models/gemini-3.8-flash:generateContent?key=${Deno.env.get("GEMINI_API_KEY") ?? ""}`,
    {
      method: "POST",
      signal: AbortSignal.timeout(9000),
      headers: { "content-type": "application/json" },
      body: JSON.stringify({
        systemInstruction: {
          parts: [{
            text: `You help a learner of Serbian (ekavian, Latin script). Give up to 5 real, commonly used Serbian synonyms ` +
              `of the word, in dictionary form and the same part of speech, matching its meaning in the sentence if one is given. ` +
              `No Croatian-only or ijekavian words, no the word itself, no invented words. If it has no true synonyms ` +
              `(a name, a preposition, a particle), return an empty list. For each give a short ${lang} translation, ` +
              `noting the nuance or register in parentheses only if it differs. ` +
              `Reply with JSON only: {"synonyms": [{"w": "...", "tr": "..."}]}.`,
          }],
        },
        contents: [{ role: "user", parts: [{ text: `Sentence: ${sentence}\nWord: ${word}` }] }],
        generationConfig: { responseMimeType: "application/json", maxOutputTokens: 600, thinkingConfig: { thinkingLevel: "low" } },
      }),
    },
  );
  if (!r.ok) {
    const detail = (await r.text()).slice(0, 300);
    console.error("gemini", r.status, detail);
    return json({ error: "llm" }, 502);
  }
  try {
    const text = (await r.json()).candidates[0].content.parts[0].text as string;
    const out = JSON.parse(text.slice(text.indexOf("{"), text.lastIndexOf("}") + 1));
    const synonyms = (out.synonyms as { w: unknown; tr: unknown }[])
      .slice(0, 5)
      .map((x) => ({ w: String(x.w ?? ""), tr: String(x.tr ?? "") }))
      .filter((x) => x.w && x.w.toLowerCase() !== word.toLowerCase());
    return json({ synonyms });
  } catch (_) {
    return json({ error: "parse" }, 502);
  }
});
