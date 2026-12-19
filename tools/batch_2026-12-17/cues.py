import json, os
D = os.path.dirname(os.path.abspath(__file__))
def build(vid, fn):
    seg = json.load(open(os.path.join(D, vid + '.json')))
    rows = []
    for l in open(os.path.join(D, fn), encoding='utf-8'):
        if not l.strip(): continue
        rng, sr, ru, en = l.rstrip('\n').split('|')
        x, y = rng.split('-') if '-' in rng else (rng, rng)
        a, b = seg[int(x)][0], seg[int(y)][1]
        S, R, E = [z.split(' ¦ ') for z in (sr, ru, en)]
        assert len(S) == len(R) == len(E), (fn, rng)
        tot = sum(len(s) for s in S); t = a
        for s, r, e in zip(S, R, E):
            d = (b - a) * len(s) / tot
            rows.append((round(t, 2), round(t + d - 0.05, 2), s, r, e)); t += d
    return sorted(rows)
import glob
CUES = {}
for vid, fn in (('WCB2TCs14rg','WCB2.txt'),('03sF9eVphj0','PSR.txt'),('dGF9kO36n5Y','RUS.txt'),('CB8qZMrfR6s','STU.txt')):
    if os.path.exists(os.path.join(D, fn)): CUES[vid] = build(vid, fn)
