import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'icons.dart';
import 'player_page.dart' show SubPage;
import 'auth_page.dart';
import 'stories_page.dart';
import 'store.dart';
import 'subs.dart';
import 'theme.dart';
import 'videos.dart';
import 'l10n.dart';

class QuizQuestion {
  QuizQuestion.fromJson(Map<String, dynamic> j)
    : task = j['t'] as String?,
      text = j['q'] as String,
      options = (j['o'] as List).cast<String>(),
      answer = j['a'] as int,
      why = j['e'] as String? ?? '';

  /// Что нужно сделать; у вопросов на понимание заданием служит сам вопрос.
  final String? task;

  /// Вопрос или фраза из ролика; слово между звёздочками подсвечено.
  final String text;
  final List<String> options;
  final int answer;

  /// Пояснение к правильному ответу — для разбора ошибок.
  final String why;
}

class QuizSection {
  QuizSection.fromJson(Map<String, dynamic> j)
    : title = j['title'] as String,
      about = j['about'] as String? ?? '',
      icon = _icons[j['icon']] ?? KIcons.tasks,
      questions = [for (final q in j['questions'] as List) QuizQuestion.fromJson(q as Map<String, dynamic>)];
  final String title, about;
  final IconData icon;
  final List<QuizQuestion> questions;
}

/// Задания к ролику лежат в assets рядом с субтитрами, а если там нет — в бакете subs в облаке; у многих роликов их нет.
Future<List<QuizSection>> loadQuiz(String videoId) async {
  Future<String> text() async {
    try {
      return await store.assetText('$videoId.quiz.json', en: '$videoId.quiz.en.json');
    } catch (_) {
      final files = cloud!.storage.from('subs');
      if (store.lang == 'en') {
        try {
          return utf8.decode(await files.download('$videoId.quiz.en.json'));
        } catch (_) {}
      }
      return utf8.decode(await files.download('$videoId.quiz.json'));
    }
  }

  try {
    final j = jsonDecode(await text()) as Map<String, dynamic>;
    return [for (final s in j['sections'] as List) QuizSection.fromJson(s as Map<String, dynamic>)];
  } catch (_) {
    return [];
  }
}

const _icons = {'idea': KIcons.idea, 'translate': KIcons.translate, 'puzzle': KIcons.puzzle};

const _cWrong = Color(0xFFFFCFC9);

/// Список заданий к ролику: карточка на раздел, на ней — пройден ли он и с каким результатом.
class QuizList extends StatelessWidget {
  const QuizList({super.key, required this.videoId, required this.sections, this.inline = false, this.flat = false});

  /// Карточки без своей заливки — когда список лежит на общем сером фоне.
  final bool flat;
  // Внутри общей прокрутки страницы список сам не прокручивается.
  final bool inline;
  final String videoId;
  final List<QuizSection> sections;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => ListView.separated(
        shrinkWrap: inline,
        physics: inline ? NeverScrollableScrollPhysics() : null,
        padding: inline
            ? EdgeInsets.only(top: 4)
            : EdgeInsets.fromLTRB(16, flat ? 0 : 8, 16, 16 + MediaQuery.paddingOf(context).bottom),
        itemCount: sections.length,
        separatorBuilder: (_, _) => SizedBox(height: flat ? 4 : 16),
        itemBuilder: (context, i) => _card(context, sections[i]),
      ),
    );
  }

  Widget _card(BuildContext context, QuizSection s) {
    final r = store.quizResult(videoId, s.title);
    return Lift(
      enabled: !flat,
      child: Material(
        color: flat ? Colors.transparent : cCard,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () {
            if (!requireAuth(context)) return;
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                settings: RouteSettings(name: 'SubPage'),
                builder: (_) => SubPage(
                  title: s.title,
                  child: QuizPage(s, videoId: videoId),
                ),
              ),
            );
          },
          child: Padding(
            padding: EdgeInsets.all(flat ? 10 : 14),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(color: cAccent, borderRadius: BorderRadius.circular(16)),
                  child: Icon(s.icon, size: 26, color: cInk),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.title,
                        style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: cText),
                      ),
                      if (s.about.isNotEmpty) ...[
                        SizedBox(height: 2),
                        Text(s.about, style: TextStyle(fontSize: 13, height: 1.3, color: cMuted)),
                      ],
                      SizedBox(height: 8),
                      Row(
                        children: [
                          if (r != null) ...[Icon(KIcons.done, size: 16, color: cAccentText), SizedBox(width: 4)],
                          if (r == null) ...[
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                              decoration: BoxDecoration(color: cViolet.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(20)),
                              child: Text(
                                '${s.questions.length} ${plural(s.questions.length, 'вопрос', 'вопроса', 'вопросов')}',
                                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: cViolet),
                              ),
                            ),
                            SizedBox(width: 8),
                            Text(
                              ui('Не пройдено'),
                              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: cFaint),
                            ),
                          ] else
                            Text(
                              ui('Пройдено · {0} из {1}', [r[0], r[1]]),
                              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: cAccentText),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(KIcons.caretRight, size: 18, color: cFaint),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Один раздел заданий: вопросы по одному, после ответа видно правильный вариант, в конце — счёт.
class QuizPage extends StatefulWidget {
  const QuizPage(this.section, {super.key, required this.videoId});
  final QuizSection section;
  final String videoId;

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int _i = 0;
  int? _picked;
  // Выбранные варианты по порядку вопросов — по ним собирается разбор ошибок.
  final _answers = <int>[];
  bool _review = false;

  List<QuizQuestion> get _qs => widget.section.questions;
  bool get _done => _i >= _qs.length;
  List<int> get _wrong => [
    for (var k = 0; k < _answers.length; k++)
      if (_answers[k] != _qs[k].answer) k,
  ];
  int get _right => _answers.length - _wrong.length;

  void _pick(int k) {
    if (_picked != null) return;
    setState(() {
      _picked = k;
      _answers.add(k);
    });
  }

  void _next() {
    setState(() {
      _i++;
      _picked = null;
    });
    if (_done) store.setQuizResult(widget.videoId, widget.section.title, _right, _qs.length);
  }

  @override
  Widget build(BuildContext context) {
    final bottom = 12 + MediaQuery.paddingOf(context).bottom;
    if (_review) return _mistakes(bottom);
    if (_done) return _result(bottom);
    final q = _qs[_i];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: (_i + (_picked == null ? 0 : 1)) / _qs.length,
                    minHeight: 6,
                    backgroundColor: cCard2,
                    color: cViolet,
                  ),
                ),
              ),
              SizedBox(width: 12),
              Text(
                '${_i + 1} / ${_qs.length}',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: cMuted),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (q.task != null) ...[
                  Text(
                    q.task!,
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: cMuted),
                  ),
                  SizedBox(height: 8),
                ],
                _question(q.text),
                SizedBox(height: 20),
                for (var k = 0; k < q.options.length; k++) ...[_option(q, k), SizedBox(height: 8)],
                // Только после ответа: до него перевод в словаре подсказывал бы.
                if (_picked != null && _hasWord(q)) Center(child: _SaveWord(q, videoId: widget.videoId, key: ValueKey(_i))),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, bottom),
          child: BigButton(
            _i == _qs.length - 1 ? ui('Результат') : ui('Дальше'),
            onTap: _picked == null ? null : _next,
          ),
        ),
      ],
    );
  }

  // Слово можно сохранить только из лексики: там оно выделено звёздочками.
  bool _hasWord(QuizQuestion q) => widget.section.icon == KIcons.translate && q.text.split('*').length > 2;

  Widget _question(String text, {double size = 20}) {
    final parts = text.split('*');
    return Text.rich(
      TextSpan(
        children: [
          for (var i = 0; i < parts.length; i++)
            TextSpan(
              text: parts[i],
              style: i.isOdd ? TextStyle(backgroundColor: cAccent, color: cInk) : null,
            ),
        ],
      ),
      style: TextStyle(fontSize: size, fontWeight: FontWeight.w700, height: 1.35, color: cText),
    );
  }

  Widget _option(QuizQuestion q, int k) {
    final answered = _picked != null;
    final right = answered && k == q.answer, wrong = answered && k == _picked && !right;
    final marked = right || wrong;
    return Semantics(
      button: true,
      label: right
          ? ui('Верно')
          : wrong
          ? ui('Неверно')
          : null,
      child: Material(
        color: right
            ? cAccent
            : wrong
            ? _cWrong
            : cCard,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: answered ? null : () => _pick(k),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    q.options[k],
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                      // Остальные варианты после ответа приглушены, чтобы взгляд шёл к правильному.
                      color: marked
                          ? cInk
                          : answered
                          ? cFaint
                          : cText,
                    ),
                  ),
                ),
                if (marked) ...[SizedBox(width: 8), Icon(right ? Icons.check : Icons.close, size: 18, color: cInk)],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _result(double bottom) {
    final all = _qs.length;
    final content = Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  ui('{0} из {1}', [_right, all]),
                  style: TextStyle(fontSize: 56, fontWeight: FontWeight.w800, letterSpacing: -1.2, color: cText),
                ),
                SizedBox(height: 8),
                Text(
                  _right == all
                      ? ui('Всё верно!')
                      : _right >= all * 0.7
                      ? ui('Хороший результат')
                      : ui('Пересмотри ролик и попробуй ещё раз'),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, height: 1.4, color: cMuted),
                ),
              ],
            ),
          ),
          // Главное действие — разбор, если есть что разбирать.
          if (_wrong.isNotEmpty) ...[
            BigButton(ui('Разбор ошибок'), onTap: () => setState(() => _review = true)),
            SizedBox(height: 8),
            BigButton(ui('Закрыть'), onTap: () => Navigator.pop(context), bg: cCard2, fg: cText),
          ] else
            BigButton(ui('Закрыть'), onTap: () => Navigator.pop(context)),
        ],
      ),
    );
    if (_right != all) return content;
    return Stack(
      children: [
        content,
        Positioned.fill(child: IgnorePointer(child: _Fireworks())),
      ],
    );
  }

  Widget _mistakes(double bottom) {
    final wrong = _wrong;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
            itemCount: wrong.length,
            separatorBuilder: (_, _) => SizedBox(height: 16),
            itemBuilder: (_, n) {
              final q = _qs[wrong[n]];
              return Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cCard,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [BoxShadow(color: Color(0x07000000), blurRadius: 3, offset: Offset(0, 1))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      ui('Вопрос {0}', [wrong[n] + 1]),
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: cFaint),
                    ),
                    SizedBox(height: 4),
                    _question(q.text, size: 16),
                    SizedBox(height: 12),
                    _answerRow(q.options[_answers[wrong[n]]], right: false),
                    SizedBox(height: 6),
                    _answerRow(q.options[q.answer], right: true),
                    if (q.why.isNotEmpty) ...[
                      SizedBox(height: 12),
                      Text(q.why, style: TextStyle(fontSize: 14, height: 1.45, color: cMuted)),
                    ],
                    if (_hasWord(q)) ...[
                      SizedBox(height: 8),
                      Align(alignment: Alignment.centerLeft, child: _SaveWord(q, videoId: widget.videoId, key: ValueKey(wrong[n]))),
                    ],
                  ],
                ),
              );
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, bottom),
          child: BigButton(ui('Закрыть'), onTap: () => Navigator.pop(context)),
        ),
      ],
    );
  }

  Widget _answerRow(String text, {required bool right}) {
    return Semantics(
      label: right ? ui('Правильный ответ') : ui('Твой ответ'),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(color: right ? cAccent : _cWrong, borderRadius: BorderRadius.circular(12)),
        child: Row(
          children: [
            Icon(right ? Icons.check : Icons.close, size: 16, color: cInk),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                text,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, height: 1.3, color: cInk),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Кнопка «добавить слово из вопроса в словарь»; повторное нажатие убирает.
class _SaveWord extends StatelessWidget {
  const _SaveWord(this.q, {super.key, required this.videoId});
  final QuizQuestion q;
  final String videoId;

  String get _word => q.text.split('*')[1];
  String get _key => _word.split(RegExp(r'\s+')).map((w) => toLat(cleanWord(w))).where((w) => w.isNotEmpty).join(' ').toLowerCase();

  Future<void> _toggle() async {
    final key = _key;
    if (store.isSaved(key)) return store.remove(key);
    final sentence = q.text.replaceAll('*', '');
    var video = videoId;
    var t = 0.0;
    Map<String, dynamic> dict = {};
    try {
      final v = videoById(videoId);
      if (v != null) {
        final subs = await store.loadSubs(v);
        if (subs != null) {
          dict = subs.dict;
          t = _cueStart(parseSubs(subs.sr), sentence);
        }
      } else {
        // Задания рассказа лежат под именем его файла, а слова помнят рассказ по wordKey.
        final story = stories.firstWhere((s) => s.asset == videoId);
        video = story.wordKey;
        dict = await storyDict(story);
        t = storyPageOf(await storyText(story), sentence).toDouble();
      }
    } catch (_) {
      // Без субтитров и словарика слово всё равно сохраняется — с переводом из задания.
    }
    await SavedWord.loadGlossary();
    store.add(
      SavedWord.fromHeard(
        key,
        tr: (dict[key] as List?)?[0] as String? ?? q.options[q.answer],
        ctx: sentence,
        t: t,
        video: video,
        dict: dict,
      ),
    );
  }

  // Реплика с выделенным словом, у которой с предложением из задания больше всего общих слов.
  double _cueStart(List<Cue> cues, String sentence) {
    Set<String> words(String s) => {for (final w in s.split(RegExp(r'\s+'))) toLat(cleanWord(w)).toLowerCase()};
    final target = words(sentence), key = _key.split(' ').first;
    var best = 0.0, score = 0;
    for (final c in cues) {
      final w = words(c.text);
      if (!w.contains(key)) continue;
      final n = w.intersection(target).length;
      if (n > score) (best, score) = (c.start, n);
    }
    return best;
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: store,
    builder: (context, _) {
      final saved = store.isSaved(_key);
      return TextButton.icon(
        onPressed: _toggle,
        style: TextButton.styleFrom(foregroundColor: cViolet),
        icon: Icon(saved ? Icons.check_rounded : Icons.add_rounded, size: 20),
        label: Text(
          ui(saved ? 'В словаре' : 'Сохранить в словарь'),
          style: TextStyle(fontFamily: kFont, fontSize: 14, fontWeight: FontWeight.w700),
        ),
      );
    },
  );
}

/// Салют на экране «всё верно»: несколько залпов подряд, без внешних пакетов.
class _Fireworks extends StatefulWidget {
  @override
  State<_Fireworks> createState() => _FireworksState();
}

class _FireworksState extends State<_Fireworks> with SingleTickerProviderStateMixin {
  static const _colors = [
    Color(0xFF7C3AED),
    Color(0xFFF59E0B),
    Color(0xFFEF4444),
    Color(0xFF22C55E),
    Color(0xFF38BDF8),
    Color(0xFFEC4899),
  ];
  late final AnimationController _c = AnimationController(vsync: this, duration: Duration(milliseconds: 2200))
    ..forward();
  late final List<_Burst> _bursts;

  @override
  void initState() {
    super.initState();
    final r = math.Random();
    _bursts = [
      for (var k = 0; k < _colors.length; k++)
        _Burst(
          start: r.nextDouble() * 0.05,
          x: 0.12 + (k + r.nextDouble() * 0.6) / _colors.length * 0.76,
          y: 0.12 + r.nextDouble() * 0.4,
          color: _colors[k],
          angles: [for (var j = 0; j < 40; j++) (j / 40) * 2 * math.pi + r.nextDouble() * 0.1],
          speeds: [for (var j = 0; j < 40; j++) 0.55 + r.nextDouble() * 0.45],
        ),
    ];
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    builder: (_, _) => CustomPaint(painter: _FireworksPainter(_bursts, _c.value)),
  );
}

class _Burst {
  _Burst({
    required this.start,
    required this.x,
    required this.y,
    required this.color,
    required this.angles,
    required this.speeds,
  });
  final double start, x, y;
  final Color color;
  final List<double> angles, speeds;
}

class _FireworksPainter extends CustomPainter {
  _FireworksPainter(this.bursts, this.t);
  final List<_Burst> bursts;
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    const life = 0.85;
    final reach = size.shortestSide * 0.5;
    for (final b in bursts) {
      final p = (t - b.start) / life;
      if (p <= 0 || p >= 1) continue;
      final ease = 1 - math.pow(1 - p, 3).toDouble();
      final paint = Paint()..color = b.color.withValues(alpha: (1 - p * p).clamp(0.0, 1.0));
      for (var j = 0; j < b.angles.length; j++) {
        final d = reach * b.speeds[j] * ease;
        final dx = b.x * size.width + math.cos(b.angles[j]) * d;
        final dy = b.y * size.height + math.sin(b.angles[j]) * d + 90 * p * p;
        canvas.drawCircle(Offset(dx, dy), 3.2 * (1 - p * 0.6), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_FireworksPainter old) => old.t != t;
}
