import sys, os, re, json, glob
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from cues import CUES
D = os.path.dirname(os.path.abspath(__file__)); OUT = sys.argv[1]
a, b = {}, {}
for f in sorted(glob.glob('app/assets/*.dict.json')):
    if not f.endswith('.en.json'): a.update(json.load(open(f)))
for f in sorted(glob.glob('app/assets/*.dict.en.json')): b.update(json.load(open(f)))
for l in open(os.path.join(D, 'dict.tsv')):
    w, r, rn, e, en = l.rstrip('\n').split('\t'); a[w] = [r, rn]; b[w] = [e, en]
cw = lambda w: re.sub(r"[^\w'-]", '', w).replace('_', '')
for vid, cues in CUES.items():
    ws = sorted({cw(w).lower() for c in cues for w in c[2].split() if cw(w)})
    for d, name, path in ((a, 'RU', 'dict'), (b, 'EN', 'dict')):
        miss = [w for w in ws if w not in d]
        print('NO', name, ' '.join(miss))
    for d, ext in ((a, 'dict.json'), (b, 'dict.en.json')):
        with open(f'{OUT}/{vid}.{ext}', 'w') as f:
            f.write('{\n' + ',\n'.join(f'{json.dumps(w, ensure_ascii=False)}:{json.dumps(d[w], ensure_ascii=False)}' for w in ws if w in d) + '\n}\n')
    print(vid, len(ws))
