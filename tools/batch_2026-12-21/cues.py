import json, os
D = os.path.dirname(os.path.abspath(__file__))
seg = [json.loads(l) for l in open(os.path.join(D, 'seg.jsonl'))]
long = json.load(open(os.path.join(D, 'long.json')))
# растянутые сегменты: время из повторного распознавания без VAD
TIMES = {0: (38.0, 42.96), 1: (48.6, 57.94), 8: (156.6, 160.9), 22: (311.0, 314.6), 110: (779.7, 781.0),
         519: (2118.4, 2121.0), 555: (2332.1, 2345.2), 807: (3224.2, 3236.6)}
rows = {}
for l in open(os.path.join(D, 'tr.txt')):
    p = l.rstrip('\n').split('|')
    rows[int(p[0])] = p[1:]
assert sorted(rows) == list(range(len(seg))), len(rows)
C = []
for i, (s, e, text) in enumerate(seg):
    ru, en, *sr = rows[i]
    sr = sr[0] if sr else text
    if i in TIMES: s, e = TIMES[i]
    e = min(e, s + max(4.0, len(sr) * 0.12))
    if i == 1:
        C += [(48.6, 57.94, "Meni je Bog dao sve. Imao sam mamu, vredne ruke, jednu celu, zdravu nogu.", "Бог дал мне всё. У меня была мама, умелые руки, одна целая, здоровая нога.", "God gave me everything. I had my mum, skilful hands, one whole, healthy leg."),
              (59.4, 61.44, "Šta ti još treba u životu?", "Что ещё нужно в жизни?", "What else do you need in life?"),
              (71.06, 75.5, "Tek kada sam zavoleo futbal, postalo mi je jasno,", "Только когда я полюбил футбол, мне стало ясно,", "Only when I fell in love with football did I realise")]
        continue
    if i == 8:
        C += [(126.24, 128.5, "Još kad si dete.", "Ещё когда ты ребёнок.", "While you're still a child."),
              (156.6, 160.9, "Bila je to prva decenija mira, posle velikog rata.", "Это было первое десятилетие мира после большой войны.", "It was the first decade of peace after the great war.")]
        continue
    C.append((s, e, sr, ru, en))
CUES = {'3QsPAH8JvIg': C}
