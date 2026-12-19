#!/usr/bin/env python3
"""Переводы начальных форм из всех словариков → app/assets/lemmas.json и lemmas.en.json.

Карточка слова показывает в заголовке начальную форму; если в словарике ролика есть только
косвенная, перевод берётся отсюда. Запускать после добавления роликов и рассказов.
"""
import collections, glob, json, os, re

assets = os.path.join(os.path.dirname(__file__), '..', 'app', 'assets')
NOTE = re.compile(r"^([^\W\d_][\w'-]*)(?:\s*\(se\)|\s+se(?!\w))?\s*($|[;—–,:(].*)")
EN_POS = {'noun', 'verb', 'adj', 'adjective', 'adv', 'adverb', 'prep', 'preposition', 'conj', 'conjunction',
          'pron', 'pronoun', 'num', 'numeral', 'particle', 'interj', 'interjection', 'infinitive',
          'participle', 'phrase', 'idiom'}

for suffix, out in (('dict.json', 'lemmas.json'), ('dict.en.json', 'lemmas.en.json')):
    bare, inline = collections.defaultdict(collections.Counter), collections.defaultdict(collections.Counter)
    for path in sorted(glob.glob(os.path.join(assets, '*.' + suffix))):
        for key, value in json.load(open(path, encoding='utf-8')).items():
            tr, note = value[0], value[1] if len(value) > 1 else ''
            m = NOTE.match(note)
            head = m[1].lower() if m and re.match('[a-zčćžšđ]', m[1].lower()) and m[1].lower() not in EN_POS else key
            if head == key:
                if tr:
                    bare[key][tr] += 1
            elif m[2].startswith(('—', '–')):
                gloss = re.split('[;(]', re.sub(r'^\s*\([^)]*\)', '', m[2][1:]))[0].strip()
                if gloss:
                    inline[head][gloss] += 1
    result = {k: c.most_common(1)[0][0] for k, c in {**inline, **bare}.items()}
    with open(os.path.join(assets, out), 'w', encoding='utf-8') as f:
        json.dump(result, f, ensure_ascii=False, separators=(',', ':'), sort_keys=True)
    print(out, len(result))
