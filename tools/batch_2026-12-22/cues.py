import json, os
D = os.path.dirname(os.path.abspath(__file__))
def build(vid):
    seg = [json.loads(l) for l in open(os.path.join(D, f'seg_{vid}.jsonl'))]
    rows = {}
    for l in open(os.path.join(D, f'tr_{vid}.txt')):
        p = l.rstrip('\n').split('|'); rows[int(p[0])] = p[1:]
    assert sorted(rows) == list(range(len(seg))), (len(rows), len(seg))
    C = []
    for i, (s, e, text) in enumerate(seg):
        ru, en, *sr = rows[i]
        if ru == '-': continue
        sr = sr[0] if sr else text
        C.append((s, min(e, s + max(4.0, len(sr) * 0.12)), sr, ru, en))
    return C
CUES = {v: build(v) for v in ('mquIKe5rvYk', 'hPHZgGxNSbo') if os.path.exists(os.path.join(D, f'tr_{v}.txt'))}
