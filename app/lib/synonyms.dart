import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'l10n.dart';
import 'store.dart';
import 'subs.dart';
import 'supabase_config.dart';
import 'theme.dart';
import 'verb_forms.dart';

typedef Synonym = ({String word, String tr});

final _cache = <String, Future<List<Synonym>?>>{};

/// Синонимы слова в значении из [sentence] (функция synonyms).
/// null — сервис недоступен, такой ответ не кэшируется.
Future<List<Synonym>?> loadSynonyms(String word, String sentence) {
  final lang = store.lang == 'en' ? 'en' : 'ru';
  final k = '$lang|$word|$sentence';
  return _cache.putIfAbsent(k, () async {
    try {
      final r = await http.get(
        Uri.parse('$supabaseUrl/functions/v1/synonyms').replace(queryParameters: {
          'w': toLat(word),
          's': toLat(sentence),
          'to': lang,
        }),
        headers: {'apikey': supabaseKey},
      ).timeout(const Duration(seconds: 12));
      if (r.statusCode == 200) {
        return [
          for (final x in jsonDecode(utf8.decode(r.bodyBytes))['synonyms'] as List)
            (word: x['w'] as String, tr: x['tr'] as String),
        ];
      }
    } catch (_) {}
    _cache.remove(k);
    return null;
  });
}

/// Кнопка «Показать синонимы»: ищем только по нажатию.
class SynonymsSection extends StatefulWidget {
  const SynonymsSection({super.key, required this.word, required this.sentence, this.row = false});

  /// Строкой на всю ширину (карточка слова), а не текстовой кнопкой.
  final bool row;
  final String word, sentence;

  @override
  State<SynonymsSection> createState() => _SynonymsSectionState();
}

class _SynonymsSectionState extends State<SynonymsSection> {
  Future<List<Synonym>?>? _found;

  void _search() => setState(() {
    _found = loadSynonyms(widget.word, widget.sentence);
  });

  Widget _button(String label) => Align(
    alignment: Alignment.centerLeft,
    child: TextButton.icon(
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      icon: Icon(Icons.expand_more_rounded, size: 18, color: cViolet),
      label: Text(
        ui(label),
        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: cViolet),
      ),
      onPressed: _search,
    ),
  );

  Widget _note(String text) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
    child: Text(ui(text), style: TextStyle(fontSize: 13, color: cMuted)),
  );

  @override
  Widget build(BuildContext context) {
    if (_found == null) {
      return widget.row ? ExpandRow(label: ui('Показать синонимы'), onTap: _search) : _button('Показать синонимы');
    }
    return FutureBuilder<List<Synonym>?>(
      future: _found,
      builder: (_, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return Padding(
            padding: const EdgeInsets.all(8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2.5, color: cViolet),
              ),
            ),
          );
        }
        final list = snap.data;
        if (list == null) return _button('Не получилось. Попробовать ещё раз');
        if (list.isEmpty) return _note('Синонимы не найдены.');
        return Container(
          margin: const EdgeInsets.only(top: 6),
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
          decoration: BoxDecoration(color: cBg, borderRadius: BorderRadius.circular(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ui('Синонимы'),
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: cFaint),
              ),
              for (final s in list)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: store.conv(s.word),
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                        if (s.tr.isNotEmpty) TextSpan(text: ' — ${s.tr}'),
                      ],
                    ),
                    style: TextStyle(fontSize: 14, height: 1.4, color: cText),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
