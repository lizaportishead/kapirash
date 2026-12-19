import 'package:flutter_test/flutter_test.dart';
import 'package:kapiras/store.dart';

void main() {
  const dict = {
    'gomilu': ['кучу', 'gomila; вин. падеж'],
    'gomile': ['кучи', 'gomila; род. падеж'],
    'gomila': ['куча', 'сущ. ж. р.'],
  };

  test('в словарь идёт начальная форма, а все её формы считаются сохранёнными', () {
    final w = SavedWord.fromHeard('gomilu', tr: 'кучу', ctx: 'na gomilu manjih', t: 1, video: 'v', dict: dict);
    expect(w.key, 'gomila');
    expect(w.tr, 'куча');
    expect(w.heard, 'gomilu');
    expect(w.form, 'Винительный падеж, ед. число');
    final back = SavedWord.fromJson(w.toJson());
    for (final f in ['gomila', 'gomilu', 'gomile']) {
      expect(back.matches(f), isTrue, reason: f);
    }
  });

  test('начальная форма и фраза сохраняются как есть', () {
    final a = SavedWord.fromHeard('gomila', tr: 'куча', ctx: '', t: 0, video: 'v', dict: dict);
    expect((a.key, a.isForm), ('gomila', false));
    final p = SavedWord.fromHeard('na gomilu', tr: 'на кучу', ctx: '', t: 0, video: 'v', dict: dict);
    expect((p.key, p.tr, p.isForm), ('na gomilu', 'на кучу', false));
  });
}
