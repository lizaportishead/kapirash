import 'package:flutter_test/flutter_test.dart';
import 'package:kapiras/store.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

  test('старые записи по форме переходят на начальную и объединяются', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    SavedWord old(String key, {bool learned = false, bool starred = false}) => SavedWord(
      key: key,
      tr: 'кучу',
      ctx: key,
      t: 0,
      video: 'нет такого',
      lemma: 'gomila',
      lemmaTr: 'куча',
      form: 'Винительный падеж',
      learned: learned,
      starred: starred,
    );
    final s = AppStore()..words = [old('gomilu', learned: true), old('gomile', starred: true)];
    await s.fillLemmas();
    await s.fillLemmas();
    final w = s.words.single;
    expect((w.key, w.tr, w.heard, w.learned, w.starred), ('gomila', 'куча', 'gomilu', true, true));
    expect(s.isSaved('gomile'), isTrue);
  });

  test('«cimati se — …» даёт начальную форму, число и перевод из заметки', () {
    const d = {
      'cimaš': ['паришься', 'cimati se — (разг.) напрягаться; 2 л. ед.'],
    };
    final w = SavedWord.fromHeard('cimaš', tr: 'паришься', ctx: '', t: 0, video: 'v', dict: d);
    expect((w.key, w.tr, w.heard, w.form), ('cimati', 'напрягаться', 'cimaš', '2 лицо ед. числа, настоящее время'));
  });

  test('слово, ошибочно сочтённое начальным, переходит на начальную форму', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    final s = AppStore()
      ..words = [
        SavedWord(key: 'cimaš', tr: 'паришься', ctx: '', t: 0, video: 'Qy6FQOPZdTU', lemma: 'cimaš', lemmaTr: 'паришься', form: ''),
      ];
    await s.fillLemmas();
    expect((s.words.single.key, s.words.single.heard), ('cimati', 'cimaš'));
  });

  test('«cimaš», вернувшаяся из аккаунта, сливается с «cimati»', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    SavedWord old() => SavedWord(key: 'cimaš', tr: 'паришься', ctx: '', t: 0, video: 'Qy6FQOPZdTU', lemma: 'cimaš', form: '');
    final s = AppStore()..words = [old()];
    await s.fillLemmas();
    s.words = [old(), ...s.words];
    await s.fillLemmas();
    expect(s.words.map((w) => w.key), ['cimati']);
  });
}
