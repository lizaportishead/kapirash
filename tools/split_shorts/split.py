#!/usr/bin/env python3
"""Режет длинные реплики шортсов на короткие. sr/ru/en режутся на одинаковое число кусков с общими таймингами.
Запуск из корня репозитория: split.py <ids.txt> [--write]. Ручные разрезы — в fixes.py: {(id, n): (sr, ru, en)} с '|'."""
import re, sys, math, os, itertools
sys.path.insert(0, os.path.dirname(__file__))
try: from fixes import FIX
except ImportError: FIX = {}
MAX_SR, MAX_TR, TARGET = 75, 105, 70

def read(p):
    out = []
    for b in re.split(r'\n\n+', open(p).read().replace('\r', '')):
        l = b.split('\n'); k = [i for i, x in enumerate(l) if '-->' in x]
        if not k: continue
        a, b_ = (t.strip() for t in l[k[0]].split('-->'))
        out.append([sec(a), sec(b_), ' '.join(l[k[0]+1:]).strip()])
    return out
def sec(t):
    v = 0
    for x in t.replace(',', '.').split()[0].split(':'): v = v * 60 + float(x)
    return v
def ts(t):
    ms = round(t * 1000); h, ms = divmod(ms, 3600000); m, ms = divmod(ms, 60000); s, ms = divmod(ms, 1000)
    return f'{h:02d}:{m:02d}:{s:02d}.{ms:03d}'

def bounds(text):
    """(позиция пробела, штраф за разрез здесь)"""
    out = []
    for m in re.finditer(r' ', text):
        i = m.start(); prev = text[:i].rstrip('"»“”)')[-1:]
        if text[i+1:i+2] in '—–': continue
        word = text[:i].split()[-1].lower()
        if prev in '.?!…': pen = 0
        elif prev in ';:': pen = 40
        elif prev in ',—–': pen = 120
        elif len(word) <= 3: pen = 2500
        else: pen = 900
        out.append((i, pen))
    return out

def cut(text, fracs):
    """Разрезает text на len(fracs)+1 кусков около долей fracs, предпочитая знаки препинания."""
    b = bounds(text); n = len(fracs); L = len(text)
    best = {(-1, 0): (0.0, [])}
    for k, f in enumerate(fracs, 1):
        for j, (pos, pen) in enumerate(b):
            c = [(v + pen + ((pos - f * L) ** 2) * 0.6, path + [pos]) for (pj, pk), (v, path) in best.items()
                 if pk == k - 1 and pj < j and (not path or pos - path[-1] > 8)]
            if c: best[(j, k)] = min(c)
    ends = [v for (j, k), v in best.items() if k == n]
    if not ends: return None
    path = min(ends)[1]; edges = [0] + path + [L]
    return [text[a:z].strip() for a, z in zip(edges, edges[1:])]

def split(sr, ru, en):
    n = max(math.ceil(len(sr) / TARGET) if len(sr) > MAX_SR else 1,
            math.ceil(max(len(ru), len(en)) / MAX_TR) if max(len(ru), len(en)) > MAX_TR else 1)
    n = min(n, len(sr.split()), len(ru.split()), len(en.split()))
    while n > 1:
        s = cut(sr, [k / n for k in range(1, n)])
        if s:
            acc = list(itertools.accumulate(len(x) + 1 for x in s))
            fr = [a / acc[-1] for a in acc[:-1]]
            r, e = cut(ru, fr), cut(en, fr)
            if r and e: return s, r, e
        n -= 1
    return [sr], [ru], [en]

ids = open(sys.argv[1]).read().split(); write = '--write' in sys.argv
changed = []
for vid in ids:
    c = {l: read(f'app/assets/{vid}.{l}.vtt') for l in ('sr', 'ru', 'en')}
    assert len({len(v) for v in c.values()}) == 1, vid
    new = {l: [] for l in c}; touched = False
    for n, (s, r, e) in enumerate(zip(c['sr'], c['ru'], c['en'])):
        if (vid, n) in FIX:
            parts = []
            for marks, orig in zip(FIX[(vid, n)], (s[2], r[2], e[2])):
                at = [0]
                for mk in marks:
                    i = orig.find(mk, at[-1] + 1); assert i > 0, (vid, n, mk, orig); at.append(i)
                parts.append([orig[x:y].strip() for x, y in zip(at, at[1:] + [len(orig)])])
            assert len({len(p) for p in parts}) == 1, (vid, n)
        else:
            parts = split(s[2], r[2], e[2])
        m = len(parts[0]); a, z = s[0], s[1]; tot = sum(len(x) for x in parts[0]); t = a
        if m > 1:
            touched = True
            if not write:
                print(f'## {vid} {n}')
                for i in range(m): print('  ', parts[0][i], ' ¦ ', parts[1][i], ' ¦ ', parts[2][i])
        for i in range(m):
            end = z if i == m - 1 else round(t + (z - a) * len(parts[0][i]) / tot, 3)
            for k, l in enumerate(('sr', 'ru', 'en')): new[l].append((t, end, parts[k][i]))
            t = end
    if touched:
        changed.append(vid)
        if write:
            for l, v in new.items():
                out = ['WEBVTT', '']
                for i, (a, z, x) in enumerate(v, 1): out += [str(i), f'{ts(a)} --> {ts(z)}', x, '']
                open(f'app/assets/{vid}.{l}.vtt', 'w').write('\n'.join(out))
print('changed', len(changed))
if write: open('tools/split_shorts/changed.txt', 'w').write('\n'.join(changed) + '\n')
