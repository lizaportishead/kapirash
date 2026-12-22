import json,glob,re
a={};b={}
for f in glob.glob('app/assets/*.dict.json'):
    if not f.endswith('.en.json'): a.update(json.load(open(f)))
for f in glob.glob('app/assets/*.dict.en.json'): b.update(json.load(open(f)))
sr=open('supabase/upload_2026-12-22/hPHZgGxNSbo.sr.vtt').read()
ws={re.sub(r"[^\w'-]",'',w).replace('_','').lower() for l in sr.split('\n') if '-->' not in l and not l.isdigit() and l!='WEBVTT' for w in l.split()}-{''}
have={l.split('|')[0] for l in open('tools/batch_2026-12-22/dict.psv')}
m=sorted(w for w in ws if (w not in a or w not in b) and w not in have)
print(len(ws),len(m)); print(' '.join(m))
