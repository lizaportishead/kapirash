import sys, os, re, json, glob
sys.path.insert(0, os.path.dirname(__file__))
import importlib; CUES = importlib.import_module(os.environ.get('CUES','cues')).CUES
a, b = {}, {}
for f in sorted(glob.glob('app/assets/*.dict.json')):
    if not f.endswith('.en.json'): a.update(json.load(open(f)))
for f in sorted(glob.glob('app/assets/*.dict.en.json')): b.update(json.load(open(f)))
new_ru, new_en = {}, {}
for l in open(os.path.join(os.path.dirname(__file__), os.environ.get('DICT','dict.tsv'))):
    if not l.strip(): continue
    w, r, rn, e, en = l.rstrip('\n').split('\t')
    new_ru[w] = [r, rn]; new_en[w] = [e, en]
extra_en = {
 'agencija': ['agency', 'agencija — agency'],
 'izneli': ['brought out', 'izneti — to bring out; past pl.'],
 'medije': ['media', 'medij — medium; acc. pl.'],
 'pričale': ['chatted', 'pričati — to talk; past fem. pl.'],
 'spašava': ['saves', 'spašavati — to save; 3rd sg.'],
 'zlatibor': ['Zlatibor', 'mountain in Serbia'],
 'pisala': ['wrote', 'pisati — to write; past fem.'],
 'gradovima': ['cities', 'grad — city; instr./loc. pl.'],
 'iznenadili': ['surprised', 'iznenaditi — to surprise; past pl.'],
 'kišne': ['rainy', 'kišan — rainy; acc. pl.'],
 'sprečiti': ['to prevent', 'sprečiti — to prevent'],
 'lgbt': ['LGBT', 'abbreviation (the mother mixes it up with ChatGPT)'],
 'operacija': ['operation', 'operacija — operation, surgery'],
 'poverenja': ['of trust', 'poverenje — trust; gen. case'],
 '1300': ['thirteen hundred', 'number: 1300'],
 '700': ['seven hundred', 'number: 700'],
 'ah': ['ah', 'interjection'],
 'halo': ['hello', 'halo — hello (on the phone)'],
}
cw = lambda w: re.sub(r"[^\w'-]", '', w).replace('_', '')
def dump(d, path):
    open(path, 'w').write('{\n' + ',\n'.join(f'{json.dumps(k, ensure_ascii=False)}:{json.dumps(v, ensure_ascii=False)}' for k, v in sorted(d.items())) + '\n}\n')
OUT = sys.argv[1]
for vid, cues in CUES.items():
    ws = sorted({cw(w).lower() for c in cues for w in c[2].split() if cw(w)})
    ru, en = {}, {}
    for w in ws:
        ru[w] = new_ru.get(w) or a[w]
        en[w] = new_en.get(w) or b.get(w) or extra_en.get(w) or (print('NO EN', w, a.get(w)) or ['?','?'])
    dump(ru, f'{OUT}/{vid}.dict.json'); dump(en, f'{OUT}/{vid}.dict.en.json')
    print(vid, len(ru))
