import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'l10n.dart';
import 'store.dart';
import 'subs.dart';
import 'theme.dart';

/// Формы глагола из таблицы спряжения в английском Викисловаре ({{sh-conj}}): настоящее время,
/// прошедшее (l-причастие по родам и числам), повелительное, вид. Загружаются при открытии карточки и кэшируются.
class VerbForms {
  VerbForms(this.aspect, this._f);

  /// impf — несовершенный, pf — совершенный, biasp — двувидовой; null — не указан.
  final String? aspect;
  final Map<String, String> _f;

  String? operator [](String key) => _f[key];

  static final _cache = <String, Future<VerbForms?>>{};

  /// Инфинитив на -ти / -ћи; остальные слова не запрашиваем.
  static bool looksLikeInfinitive(String s) {
    final l = toLat(s).toLowerCase();
    return !l.contains(' ') && l.length > 3 && (l.endsWith('ti') || l.endsWith('ći'));
  }

  /// null — это не глагол (или страницы с таблицей нет); ошибка сети не кэшируется.
  static Future<VerbForms?> load(String lemma) {
    final k = toLat(lemma).toLowerCase();
    return _cache.putIfAbsent(k, () async {
      try {
        final r = await http
            .get(
              Uri.https('en.wiktionary.org', '/w/api.php', {
                'action': 'parse',
                'page': k,
                'prop': 'wikitext',
                'format': 'json',
                'formatversion': '2',
                'origin': '*',
              }),
              headers: kIsWeb ? null : {'Api-User-Agent': 'KapirasApp'},
            )
            .timeout(const Duration(seconds: 12));
        if (r.statusCode != 200) {
          // Страницы нет (404/200 с error) — не глагол; остальное повторим при следующем открытии.
          if (r.statusCode >= 500) _cache.remove(k);
          return null;
        }
        return _parse(_decode(r.body));
      } catch (_) {
        _cache.remove(k);
        return null;
      }
    });
  }

  static String _decode(String body) {
    final m = RegExp(r'"wikitext"\s*:\s*("(?:[^"\\]|\\.)*")').firstMatch(body);
    if (m == null) return '';
    return _unescape(m.group(1)!);
  }

  static String _unescape(String lit) {
    final s = lit.substring(1, lit.length - 1);
    return s.replaceAllMapped(RegExp(r'\\(u[0-9a-fA-F]{4}|.)'), (m) {
      final g = m.group(1)!;
      if (g.length == 5) return String.fromCharCode(int.parse(g.substring(1), radix: 16));
      switch (g) {
        case 'n':
          return '\n';
        case 't':
          return '\t';
        default:
          return g;
      }
    });
  }

  static VerbForms? _parse(String wt) {
    final start = wt.indexOf('==Serbo-Croatian==');
    if (start < 0) return null;
    var sec = wt.substring(start + 18);
    final next = RegExp(r'\n==[^=]').firstMatch(sec);
    if (next != null) sec = sec.substring(0, next.start);
    final c = sec.indexOf('{{sh-conj');
    if (c < 0) return null;
    final end = sec.indexOf('\n}}', c);
    final block = sec.substring(c, end < 0 ? sec.length : end);
    final f = <String, String>{};
    for (final line in block.split('\n')) {
      final m = RegExp(r'^\|\s*([\w.]+)\s*=(.*)$').firstMatch(line);
      if (m == null) continue;
      final v = _clean(m.group(2)!);
      if (v.isNotEmpty) f[m.group(1)!] = v;
    }
    if (f['app.ms'] == null && f['pr.1s'] == null) return null;
    final asp = RegExp(r'\{\{sh-verb\|[^|}]*\|(impf|pf|biasp)').firstMatch(sec)?.group(1);
    return VerbForms(asp, f);
  }

  /// Значение поля таблицы: без викиразметки, пометок («(impf.)») и ударений, варианты — через « / ».
  static String _clean(String v) {
    v = v
        .replaceAll(RegExp(r'<br\s*/?>'), ' / ')
        .replaceAll(RegExp(r"''[^']*''"), '')
        .replaceAllMapped(RegExp(r'\[\[(?:[^\]|]*\|)?([^\]]*)\]\]'), (m) => m.group(1)!)
        .replaceAll(RegExp(r'<[^>]+>'), '');
    final seen = <String>{};
    for (final p in v.split(RegExp(r'\s*[/,]\s*'))) {
      final w = _plain(p.trim());
      if (w.isNotEmpty) seen.add(w);
    }
    return seen.take(3).join(' / ');
  }

  static const _marks = {
    'àáȁȃāâ': 'a',
    'èéȅȇēê': 'e',
    'ìíȉȋīî': 'i',
    'òóȍȏōô': 'o',
    'ùúȕȗūû': 'u',
    'ȑȓŕ': 'r',
  };

  static String _plain(String s) {
    s = s.replaceAll(RegExp('[̀-ͯ]'), '');
    final b = StringBuffer();
    for (final ch in s.split('')) {
      var out = ch;
      for (final e in _marks.entries) {
        if (e.key.contains(ch)) out = e.value;
      }
      b.write(out);
    }
    return b.toString();
  }
}

/// Блок «Формы глагола» в карточке слова. Для не-глаголов и при ошибке сети ничего не показывает.
class VerbFormsBlock extends StatelessWidget {
  const VerbFormsBlock({super.key, required this.lemma});
  final String lemma;

  @override
  Widget build(BuildContext context) {
    if (!VerbForms.looksLikeInfinitive(lemma)) return const SizedBox.shrink();
    return FutureBuilder<VerbForms?>(
      future: VerbForms.load(lemma),
      builder: (_, snap) {
        final v = snap.data;
        return AnimatedSize(
          duration: const Duration(milliseconds: 180),
          alignment: Alignment.topCenter,
          child: v == null ? const SizedBox(width: double.infinity) : _VerbCard(v),
        );
      },
    );
  }
}

String _show(String? s) {
  if (s == null) return '—';
  return s.split(' / ').map((x) => store.stressed(x)).join(' / ');
}

class _VerbCard extends StatefulWidget {
  const _VerbCard(this.v);
  final VerbForms v;

  @override
  State<_VerbCard> createState() => _VerbCardState();
}

class _VerbCardState extends State<_VerbCard> {
  bool _open = false;

  Widget _cell(String label, String? form) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 12, color: cMuted)),
        const SizedBox(height: 2),
        Text(
          _show(form),
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, height: 1.2, color: cText),
        ),
      ],
    ),
  );

  Widget _grid(List<(String, String?)> items) => Column(
    children: [
      for (var i = 0; i < items.length; i += 2)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _cell(items[i].$1, items[i].$2),
              if (i + 1 < items.length) _cell(items[i + 1].$1, items[i + 1].$2) else const Spacer(),
            ],
          ),
        ),
    ],
  );

  Widget _title(String t) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Text(t, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: cFaint)),
  );

  @override
  Widget build(BuildContext context) {
    final v = widget.v;
    if (v['app.ms'] == null) return const SizedBox(width: double.infinity);
    final aspect = switch (v.aspect) {
      'impf' => ui('несовершенный вид'),
      'pf' => ui('совершенный вид'),
      'biasp' => ui('двувидовой'),
      _ => null,
    };
    final hasPresent = v['pr.1s'] != null;
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Material(
        color: cBg,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _title([ui('Прошедшее время'), ?aspect].join(' · ')),
              _grid([
                (ui('м. р.'), v['app.ms']),
                (ui('ж. р.'), v['app.fs']),
                (ui('ср. р.'), v['app.ns']),
                (ui('мн. ч.'), v['app.mp']),
              ]),
              if (hasPresent)
                AnimatedSize(
                  duration: const Duration(milliseconds: 180),
                  alignment: Alignment.topCenter,
                  child: _open
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const SizedBox(height: 4),
                            _title(ui(v.aspect == 'pf' ? 'Будущее простое' : 'Настоящее время')),
                            _grid([
                              ('ja', v['pr.1s']),
                              ('mi', v['pr.1p']),
                              ('ti', v['pr.2s']),
                              ('vi', v['pr.2p']),
                              ('on / ona / ono', v['pr.3s']),
                              ('oni', v['pr.3p']),
                            ]),
                            if (v['impt.2s'] != null) ...[
                              _title(ui('Повелительное наклонение')),
                              _grid([
                                ('ti', v['impt.2s']),
                                ('mi', v['impt.1p']),
                                ('vi', v['impt.2p']),
                              ]),
                            ],
                          ],
                        )
                      : const SizedBox(width: double.infinity),
                ),
              if (hasPresent)
                TextButton.icon(
                  style: TextButton.styleFrom(foregroundColor: cViolet, visualDensity: VisualDensity.compact),
                  icon: Icon(_open ? Icons.expand_less_rounded : Icons.expand_more_rounded, size: 20),
                  label: Text(
                    _open ? ui('Скрыть спряжение') : ui('Показать спряжение'),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  onPressed: () => setState(() => _open = !_open),
                )
              else
                const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
