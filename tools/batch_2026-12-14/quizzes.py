import random
Q = {}
Q['D2mmhGeobAg'] = {
'M': [
 ("Что на самом деле объявляет автор ролика?", "What is the creator really announcing?",
  ["Что теперь будет выступать без шапки", "Что закрывает канал", "Что уходит в певцы", "Что переезжает в Корею"], ["That from now on he'll appear without the hat", "That he's closing the channel", "That he's becoming a singer", "That he's moving to Korea"], 0,
  "Samo, jedina promena je što se kapa skida.", "единственное изменение — шапка снимается.", "the only change is that the hat comes off."),
 ("Почему ему надоела шапка?", "Why is he fed up with the hat?",
  ["В ней жарко, она воняет и может развалиться при стирке", "Она ему мала", "Её всё время крадут", "Зрители требуют её снять"], ["It's hot, it stinks and might fall apart if washed", "It's too small", "People keep stealing it", "Viewers demand that he take it off"], 0,
  "Prevruće mi je u njoj, smrdi i plašim se da je operem da se ne bi raspala.", "в ней жарко, она воняет, а стирать её страшно.", "it's hot, it stinks, and he's afraid to wash it."),
 ("Что ему мешает делать более амбициозные видео?", "What holds back his more ambitious videos?",
  ["Он всё делает один", "Ему скучна история", "У него нет камеры", "Ему запретили снимать"], ["He does everything alone", "History bores him", "He has no camera", "He was banned from filming"], 0,
  "Problem je što i dalje sve radim sam.", "проблема в том, что я всё ещё всё делаю сам.", "the problem is that he still does everything himself."),
 ("Что выйдет в следующем видео через две недели?", "What is the next video, out in two weeks, about?",
  ["Сербская армия на Корфу", "География Турции", "Корейская война", "Финал с немцами"], ["The Serbian army on Corfu", "The geography of Turkey", "The Korean War", "The final against the Germans"], 0,
  "Da, konačno video o oporavku srpske vojske na Krfu.", "наконец-то видео о восстановлении сербской армии на Корфу.", "finally a video about the Serbian army's recovery on Corfu."),
 ("Как он относится к славе?", "How does he feel about fame?",
  ["Не хочет быть известным", "Мечтал о ней с детства", "Считает её лучшей мотивацией", "Хочет миллион подписчиков"], ["He doesn't want to be famous", "He dreamed of it since childhood", "He thinks it's the best motivator", "He wants a million followers"], 0,
  "Ne želim da budem poznat, ali nažalost, to ide u sklopu pravljenja videa koje gledaju stotine hiljada ljudi.", "он не хочет известности, но она идёт в комплекте.", "he doesn't want it, but it comes with the job."),
 ("Кем он изначально планировал зарабатывать на жизнь?", "How did he originally plan to earn a living?",
  ["Программированием", "Пением", "Преподаванием географии", "Монтажом"], ["Programming", "Singing", "Teaching geography", "Video editing"], 0,
  "Da zarađujem od programiranja, kao što je prvobitni plan bio", "изначально план был зарабатывать программированием.", "the original plan was programming."),
 ("Что он говорит о личном инстаграме?", "What does he say about a private Instagram?",
  ["У него его никогда не было", "Он его недавно удалил", "Там одни фото шапки", "Он открыт только для спонсоров"], ["He has never had one", "He deleted it recently", "It's all photos of the hat", "It's only open to sponsors"], 0,
  "Tako da, nikad nisam imao privatni Instagram, nemam ga ni sad.", "личного инстаграма никогда не было и нет.", "he never had one and doesn't now."),
 ("Друзья ли ему зрители, по его словам?", "According to him, are viewers his friends?",
  ["Нет, даже если им кажется, что они его знают", "Да, все до одного", "Только подписчики Patreon", "Только те, кто с ним сфотографировался"], ["No, even if they feel they know him", "Yes, every one of them", "Only Patreon subscribers", "Only those who took a photo with him"], 0,
  "Ja ti nisam prijatelj.", "я тебе не друг.", "I'm not your friend."),
],
'L': [
 ("Iskreno, *smorila* me kapa.", ["достала", "согрела", "спасла", "удивила"], ["fed up, bored", "warmed", "saved", "surprised"], 0, "smoriti — достать, надоесть (разг.)", "smoriti — to bore, to get on one's nerves (colloquial)"),
 ("*Šalu* na stranu", ["шутку", "шапку", "обиду", "работу"], ["joke", "hat", "grudge", "work"], 0, "šalu na stranu — шутки в сторону", "šalu na stranu — joking aside"),
 ("Previše je ovo posla za jednu *osobu*.", ["человека", "неделю", "комнату", "зарплату"], ["person", "week", "room", "salary"], 0, "osoba — человек, персона", "osoba — person"),
 ("*Pretplati se.*", ["Подпишись", "Заплати", "Отпишись", "Поделись"], ["Subscribe", "Pay up", "Unsubscribe", "Share"], 0, "pretplatiti se — подписаться", "pretplatiti se — to subscribe"),
 ("Vidite kako je *izvodljivo*.", ["осуществимо", "невыносимо", "выгодно", "забавно"], ["doable", "unbearable", "profitable", "funny"], 0, "izvodljivo — осуществимо", "izvodljivo — feasible"),
 ("Ne *bulji*, ne budi nekulturan.", ["пялься", "кричи", "толкайся", "обижайся"], ["stare", "shout", "push", "sulk"], 0, "buljiti — пялиться", "buljiti — to stare"),
 ("*Otkud* da je baš sada", ["почему вдруг, откуда", "надолго ли", "куда", "сколько"], ["how come", "for how long", "where to", "how much"], 0, "otkud — откуда; как это вышло", "otkud — where from; how come"),
 ("*Doduše*, upravo treniram jednog editora", ["правда, впрочем", "наконец", "никогда", "вместе"], ["admittedly, though", "finally", "never", "together"], 0, "doduše — правда, впрочем", "doduše — admittedly, though"),
],
'G': [
 ("Выбери предлог", "ja moram da vam se otvorim ___ jedne stvari", ["povodom", "umesto", "protiv", "posle"], 0, "povodom + род. п. — по поводу", "povodom + genitive — regarding"),
 ("Выбери предлог", "Prevruće mi je ___ njoj", ["u", "na", "o", "po"], 0, "u + местн. п.: в ней", "u + locative: in it"),
 ("Выбери форму глагола", "Mene je već ___, a smoriće i vas.", ["smorilo", "smorio", "smorila", "smorili"], 0, "Безличная конструкция — ср. род: mene je smorilo", "Impersonal construction takes neuter: mene je smorilo"),
 ("Выбери вид глагола", "Želim da ___ više ozbiljnih i dužih dokumentaraca.", ["pravim", "napravim", "pravio", "praviti"], 0, "Повторяющееся действие — несов. вид: pravim", "Repeated action needs the imperfective: pravim"),
 ("Выбери форму прилагательного", "s ovom ___ glavom i bradom", ["proćelavom", "proćelava", "proćelavu", "proćelave"], 0, "Твор. п. ж. р.: s proćelavom glavom", "Instrumental feminine: s proćelavom glavom"),
 ("Выбери правильную форму слова", "Želim da pravim više ___ i dužih dokumentaraca.", ["ozbiljnih", "ozbiljni", "ozbiljne", "ozbiljnim"], 0, "više + род. п. мн.: ozbiljnih", "više + genitive plural: ozbiljnih"),
 ("Выбери правильную форму слова", "Ne mogu više da se nosim sa ovom ___", ["laži", "laž", "lažima", "lažju"], 0, "sa ovom laži — твор. п. ж. р. на согласный", "sa ovom laži — instrumental of a consonant-stem feminine noun"),
 ("Выбери правильную форму слова", "Hvala na ___, dobri ljudi.", ["pažnji", "pažnju", "pažnja", "pažnje"], 0, "hvala na + местн. п.", "hvala na + locative"),
],
}
def mix(seq, oi, ai):
    # the app keeps option order, so rotate the correct answer
    out = []
    for n, x in enumerate(seq):
        x = list(x); a = x[ai]; k = (n * 3 + 1 + n // 4) % 4
        for i in oi:
            o = list(x[i]); c = o.pop(a); o.insert(k, c); x[i] = o
        x[ai] = k; out.append(tuple(x))
    return out
for d in Q.values():
    d['M'] = mix(d['M'], (2, 3), 4); d['L'] = mix(d['L'], (1, 2), 3); d['G'] = mix(d['G'], (2,), 3)
