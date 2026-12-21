import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import 'clips_page.dart';
import 'creator_page.dart';
import 'icons.dart';
import 'kap_loader.dart';
import 'phrase.dart';
import 'recommend.dart';
import 'quiz_page.dart';
import 'store.dart';
import 'subs.dart';
import 'theme.dart';
import 'video_card.dart';
import 'processing_page.dart';
import 'videos.dart';
import 'analytics.dart';
import 'deep_link.dart';
import 'install_banner.dart';
import 'fullscreen_io.dart' if (dart.library.js_interop) 'fullscreen_web.dart';
import 'install_io.dart' if (dart.library.js_interop) 'install_web.dart' show isStandalone;
import 'l10n.dart';

/// Открывает плеер поверх таббара; у клипов из TikTok он свой, вертикальный.
/// [replace] — новый плеер встаёт на место текущего, а не поверх него.
void openVideo(BuildContext context, Video v, {double? startAt, bool replace = false}) {
  if (v.tiktok) return openClip(context, v, startAt: startAt);
  // Свой ролик, пока субтитры не готовы, смотреть нельзя: показываем, как идёт подготовка.
  if (v.mine && store.myVideo(v.id)?.status != SubsStatus.ready) return openProcessing(context, v);
  store.markWatched(v.id);
  trackEvent('video_opened', {'video_id': v.id});
  final route = MaterialPageRoute<void>(
    settings: urlSettings('PlayerPage', '/video/${v.id}'),
    builder: (_) => PlayerPage(video: v, startAt: startAt),
  );
  replace ? Navigator.of(context).pushReplacement(route) : Navigator.of(context).push(route);
}

/// Видео развёрнуто на весь экран: десктопная оболочка прячет боковое меню.
final playerImmersive = ValueNotifier<bool>(false);

class PlayerPage extends StatefulWidget {
  const PlayerPage({super.key, required this.video, this.startAt});
  final Video video;
  final double? startAt;

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> {
  // Блок субтитров под видео: карточка слова на десктопе встаёт вровень с его верхом.
  final _subsKey = GlobalKey();
  late final YoutubePlayerController _yt;
  StreamSubscription<YoutubeVideoState>? _sub;
  final _rate = ValueNotifier<double>(1);
  List<Cue> _sr = [], _ru = [];
  bool _subsLoading = true;
  bool _roughClosed = false;
  // Десктоп: видео на весь экран, субтитры снизу на чёрном.
  bool _full = false;
  late final void Function() _offFullscreenExit;
  Map<String, dynamic> _dict = {};
  List<QuizSection> _quiz = [];
  // Какие строки субтитров показывать — настраивается кнопкой в шапке.
  bool get _showSr => store.showSr;
  bool get _showRu => store.showRu;
  // Текущая фраза; за ней следит и открытый поверх плеера экран с полным текстом.
  final _curN = ValueNotifier<int>(-1);
  DateTime _holdUntil = DateTime(0);
  int get _cur => _curN.value;
  // Где сейчас плеер; null, пока ролик не запускали, — чтобы не затереть сохранённое место нулём.
  double? _pos;
  double _savedPos = -1;
  // Ключ не даёт плееру перезагрузиться, когда поворот экрана переставляет его в другую раскладку.
  final _playerKey = GlobalKey();
  // Слово, открытое карточкой в правой колонке на десктопе.
  final _word = ValueNotifier<(String, Cue, Rect)?>(null);

  // Кнопка «Словарь» — сюда улетает шторка со словом.
  final _wordsKey = GlobalKey();
  String get videoId => widget.video.id;
  // На странице ролика — только слова, сохранённые из него.
  List<SavedWord> get _words => store.words.where((w) => w.video == videoId).toList();
  void _onStore() {
    setState(() {});
    // Субтитры своего ролика могут доготовиться, пока плеер открыт.
    if (_sr.isEmpty && widget.video.mine) _load();
  }

  @override
  void initState() {
    super.initState();
    store.addListener(_onStore);
    _offFullscreenExit = onBrowserFullscreenExit(() {
      if (mounted && _full) _setFull(false);
    });
    _yt = YoutubePlayerController(
      params: YoutubePlayerParams(
        enableCaption: false,
        interfaceLanguage: 'ru',
        strictRelatedVideos: true,
        showFullscreenButton: true,
      ),
    );
    _rate.addListener(_applyRate);
    _cueVideo();
    _sub = _yt.videoStateStream.listen((s) => _onTime(s.position.inMilliseconds / 1000));
    _load();
    loadQuiz(videoId).then((q) {
      store.setQuizCount(videoId, q.length);
      if (mounted && q.isNotEmpty) setState(() => _quiz = q);
    });
  }

  // Плеер в WebView может стартовать дольше 30 секунд, которые ждёт пакет, — тогда пробуем ещё раз.
  Future<void> _cueVideo() async {
    for (var i = 0; i < 6 && mounted; i++) {
      try {
        // Без явного места открываем там, где остановились в прошлый раз.
        await _yt.cueVideoById(videoId: videoId, startSeconds: widget.startAt ?? store.positionOf(videoId));
        return;
      } on TimeoutException {
        continue;
      }
    }
  }

  Future<void> _load() async {
    final subs = await store.loadSubs(widget.video);
    if (!mounted) return;
    if (subs == null) return setState(() => _subsLoading = false);
    setState(() {
      _subsLoading = false;
      _sr = parseSubs(subs.sr);
      _ru = parseSubs(subs.ru);
      _dict = subs.dict;
      if (_cur < 0 && _sr.isNotEmpty) _curN.value = 0;
    });
  }

  @override
  void dispose() {
    store.removeListener(_onStore);
    _offFullscreenExit();
    if (_full) {
      setBrowserFullscreen(false);
      // Во время разбора дерева оболочку перестраивать нельзя.
      Future.microtask(() => playerImmersive.value = false);
    }
    _rate.removeListener(_applyRate);
    _rate.dispose();
    _savePos(leaving: true);
    _sub?.cancel();
    _yt.close();
    _curN.dispose();
    _word.dispose();
    super.dispose();
  }

  void _savePos({bool leaving = false}) {
    final t = _pos;
    if (t == null) return;
    final total = _yt.value.metaData.duration.inSeconds;
    // Досмотренный до конца (или почти) ролик в следующий раз начинаем сначала.
    final done = _yt.value.playerState == PlayerState.ended || (total > 0 && t > total - 5);
    store.setPosition(videoId, done ? null : t);
    // Шкала на превью: досмотренный ролик закрашен целиком.
    if (done || total > 0) store.setProgress(videoId, done ? 1 : t / total, notify: leaving);
    _savedPos = t;
  }

  void _onTime(double t) {
    if (_pos != null || _yt.value.playerState == PlayerState.playing) {
      _pos = t;
      // Приложение могут закрыть без dispose, поэтому сохраняем и по ходу просмотра.
      if ((t - _savedPos).abs() >= 5) _savePos();
    }
    if (_sr.isEmpty) return;
    var i = cueAt(_sr, t);
    if (i < 0) {
      for (var k = _sr.length - 1; k >= 0; k--) {
        if (_sr[k].start <= t) {
          i = k;
          break;
        }
      }
    }
    if (i < 0 || i == _cur) return;
    // Сразу после нажатия «следующая фраза» плеер ещё присылает время до перемотки — не откатываем фразу назад.
    if (DateTime.now().isBefore(_holdUntil)) return;
    setState(() => _curN.value = i);
  }

  void _applyRate() => _yt.setPlaybackRate(_rate.value);

  void _seek(double t) {
    final to = t < 0.15 ? 0.0 : t - 0.15;
    // В вебе iframe-обёртка принимает у player.* только один JSON-аргумент, а seekTo шлёт два и молча
    // не срабатывает, — там перематываем через loadVideoById (один объект-аргумент).
    if (kIsWeb) {
      _yt.loadVideoById(videoId: videoId, startSeconds: to);
      if (_rate.value != 1) _applyRate();
      return;
    }
    _yt.seekTo(seconds: to, allowSeekAhead: true);
    _yt.playVideo();
  }

  void _step(int d) {
    if (_sr.isEmpty) return;
    final i = ((_cur < 0 ? 0 : _cur) + d).clamp(0, _sr.length - 1);
    _holdUntil = DateTime.now().add(Duration(milliseconds: 700));
    setState(() => _curN.value = i);
    _seek(_sr[i].start);
  }

  String _ruFor(Cue c) {
    final j = cueAt(_ru, (c.start + c.end) / 2);
    return j >= 0 ? _ru[j].text : '';
  }

  void _setFull(bool on) {
    _word.value = null;
    setBrowserFullscreen(on);
    playerImmersive.value = on;
    setState(() => _full = on);
  }

  // На весь экран правой колонки нет: карточка слова открывается по центру, поверх видео.
  void _openWordFull(String raw, Cue cue) {
    showDialog<void>(
      context: context,
      builder: (c) => Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 520, maxHeight: MediaQuery.sizeOf(c).height - 48),
          child: PointerInterceptor(
            child: Material(
              color: cCard,
              borderRadius: BorderRadius.circular(12),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                children: [
                  // compact оставляет справа в заголовке место под крестик.
                  WordCard(raw: raw, cue: cue, dict: _dict, videoId: videoId, compact: true, onClose: () => Navigator.pop(c)),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: IconButton(
                      tooltip: ui('Закрыть'),
                      icon: Icon(Icons.close, size: 20, color: cMuted),
                      onPressed: () => Navigator.pop(c),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openWord(String raw, Cue cue, Rect at) {
    if (cleanWord(raw).isEmpty) return;
    _yt.pauseVideo();
    if (_full) return _openWordFull(raw, cue);
    if (MediaQuery.sizeOf(context).width >= 960) {
      final w = _word.value;
      // Повторное нажатие на то же слово закрывает карточку.
      _word.value = w != null && w.$1 == raw && w.$2.start == cue.start ? null : (raw, cue, at);
      return;
    }
    showWord(context, raw: raw, cue: cue, dict: _dict, videoId: videoId, flyTo: _wordsKey);
  }

  @override
  Widget build(BuildContext context) {
    final cue = _cur >= 0 && _cur < _sr.length ? _sr[_cur] : null;
    final size = MediaQuery.sizeOf(context);
    // Свою раскладку показываем вместо полноэкранного режима плеера, поэтому autoFullScreen выключен.
    final player = ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: YoutubePlayer(key: _playerKey, controller: _yt, autoFullScreen: false),
    );
    // Плашка над видео, если речь распознана не целиком; в полноэкранной раскладке плеера её нет.
    final framed = widget.video.roughSubs && !_roughClosed && !store.roughHidden(widget.video.id)
        ? Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [_roughBanner(), player],
          )
        : player;
    // На планшете и в горизонтальном положении хватает высоты для обычной раскладки.
    if (size.width > size.height && size.height < 600) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) maybeShowLandscapeInstallDialog(context);
      });
      // В установленном приложении панелей браузера нет: видео на весь экран, субтитры снизу на чёрном.
      if (isStandalone()) return _landscapeBottom(player, cue);
      return _landscape(player, cue);
    }
    if (size.width >= 960) return _full ? _fullscreen(player, cue) : _desktop(framed, cue);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 720),
            child: Padding(
              padding: EdgeInsets.fromLTRB(12, 0, 12, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(children: [_back(), Spacer(), _youtubeButton(), LikeButton(widget.video.id), _settingsButton(onText: _openText)]),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding: EdgeInsets.fromLTRB(4, 0, 4, 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _avatar(),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        widget.video.title,
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          height: 1.3,
                                          color: cText,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      _channel(avatar: false),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          framed,
                          SizedBox(height: 10),
                          _current(cue),
                          _next(),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  _links(),
                  SizedBox(height: 12 + MediaQuery.paddingOf(context).bottom),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _roughBanner() {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(color: Color(store.dark ? 0xFF2A2447 : 0xFFE9E5FD), borderRadius: BorderRadius.circular(12)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, size: 18, color: cAccentText),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              ui('Часть речи не распознана — такие места помечены «[…]».'),
              style: TextStyle(fontSize: 13, height: 1.35, color: cAccentText),
            ),
          ),
          SizedBox(width: 4),
          InkResponse(
            onTap: () {
              store.hideRough(widget.video.id);
              setState(() => _roughClosed = true);
            },
            radius: 16,
            child: Padding(
              padding: EdgeInsets.all(2),
              child: Icon(Icons.close_rounded, size: 18, color: cAccentText),
            ),
          ),
        ],
      ),
    );
  }

  // Десктоп: шапка на всю ширину; под ней слева видео вместе с текущей фразой, справа — текст, слова и задания.
  Widget _desktop(Widget player, Cue? cue) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 4,
                children: [
                  _back(),
                  _avatar(),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.video.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, height: 1.3, color: cText),
                        ),
                        SizedBox(height: 2),
                        _channel(avatar: false),
                      ],
                    ),
                  ),
                  _youtubeButton(),
                  LikeButton(widget.video.id),
                  _settingsButton(),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 4, 24, 24),
                // Справа — 4/15 ширины, но не уже 360: иначе вкладки и подписи заданий обрезаются.
                child: LayoutBuilder(builder: (context, row) => Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 24,
                  children: [
                    Expanded(
                      child: Container(
                        child: LayoutBuilder(
                          builder: (context, c) => SingleChildScrollView(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(minHeight: c.maxHeight),
                              child: Align(
                                alignment: Alignment.topCenter,
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(maxWidth: 960),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      player,
                                      SizedBox(height: 16),
                                      KeyedSubtree(key: _subsKey, child: _current(cue)),
                                      _next(),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: math.max(360, (row.maxWidth - 24) * 4 / 15), child: _sidePanel()),
                  ],
                )),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fullscreen(Widget player, Cue? cue) {
    final ru = cue != null && _showRu ? _ruFor(cue) : '';
    return CallbackShortcuts(
      bindings: {const SingleActivator(LogicalKeyboardKey.escape): () => _setFull(false)},
      child: Focus(
        autofocus: true,
        child: Scaffold(
          backgroundColor: Colors.black,
          body: Column(
            children: [
              Expanded(
                child: LayoutBuilder(
                  builder: (context, c) {
                    final w = math.min(c.maxWidth, c.maxHeight * 16 / 9);
                    return Center(child: SizedBox(width: w, height: w * 9 / 16, child: player));
                  },
                ),
              ),
              // Высота постоянная, чтобы видео не прыгало при смене фразы.
              SizedBox(
                height: 150,
                child: Row(
                  children: [
                    SizedBox(width: 16),
                    _stepArrow(-1),
                    IconButton(
                      tooltip: ui('Ещё раз'),
                      icon: Icon(KIcons.refresh, size: 22, color: cOnInk),
                      onPressed: () => _step(0),
                    ),
                    _stepArrow(1),
                    Expanded(
                      child: Center(
                        child: SingleChildScrollView(
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (cue != null && _showSr)
                                PhraseWords(cue, onSelectStart: _yt.pauseVideo, onWord: (w, at) => _openWord(w, cue, at), center: true, color: cOnInk),
                              if (ru.isNotEmpty) ...[
                                SizedBox(height: 6),
                                Text(
                                  ru,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, height: 1.4, color: cOnInk.withValues(alpha: 0.75)),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                    ValueListenableBuilder(valueListenable: _rate, builder: (context, rate, _) => _speedMenu(rate, color: cOnInk)),
                    SizedBox(width: 8),
                    IconButton(
                      tooltip: ui('Выйти из полноэкранного режима'),
                      icon: Icon(Icons.fullscreen_exit_rounded, size: 28, color: cOnInk),
                      onPressed: () => _setFull(false),
                    ),
                    SizedBox(width: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sidePanel() {
    return VideoSidePanel(
      videoId: videoId,
      sr: _sr,
      cur: _curN,
      ruFor: _showRu ? _ruFor : (_) => '',
      showSr: _showSr,
      onSeek: _seek,
      dict: _dict,
      subsLoading: _subsLoading,
      quiz: _quiz,
      word: _word,
      flyTo: _wordsKey,
      onPause: _yt.pauseVideo,
      alignTo: _subsKey,
    );
  }

  // Горизонтальный телефон: видео слева на всю высоту, справа — панель с фразой и стрелками.
  // Горизонтальный режим в установленном приложении: видео сверху, под ним на чёрном фраза со стрелками.
  Widget _landscapeBottom(Widget player, Cue? cue) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, c) {
                      final w = (c.maxHeight * 16 / 9).clamp(0.0, c.maxWidth);
                      return Center(child: SizedBox(width: w, height: c.maxHeight, child: player));
                    },
                  ),
                ),
                SizedBox(
                  height: 84,
                  child: Row(
                    children: [
                      _stepArrow(-1),
                      Expanded(child: Center(child: _strip(cue, big: true))),
                      _stepArrow(1),
                    ],
                  ),
                ),
              ],
            ),
            Align(alignment: Alignment.topLeft, child: _back(color: cOnInk)),
          ],
        ),
      ),
    );
  }

  // Минимальная ширина панели с фразой в горизонтальном режиме.
  static const _minPanel = 260.0;

  Widget _landscape(Widget player, Cue? cue) {
    // Вырез слева считаем снаружи SafeArea: внутри него отступ уже снят.
    final leftInset = MediaQuery.paddingOf(context).left;
    return Scaffold(
      body: Row(
        children: [
          ColoredBox(
            color: Colors.black,
            child: SafeArea(
              right: false,
              child: LayoutBuilder(
                builder: (context, c) {
                  final h = c.maxHeight;
                  // Видео не шире 80% экрана и так, чтобы справа оставалось не меньше _minPanel: иначе фраза рвётся по буквам.
                  final screen = MediaQuery.sizeOf(context).width;
                  final maxW = (screen * 0.8).clamp(0.0, screen - leftInset - _minPanel);
                  final w = (h * 16 / 9).clamp(0.0, maxW);
                  return SizedBox(width: w, height: h, child: Center(child: player));
                },
              ),
            ),
          ),
          Expanded(
            child: ColoredBox(
              color: Colors.black,
              child: SafeArea(
                left: false,
                child: Stack(
                  children: [
                    Column(
                      children: [
                        // Фраза по центру панели; высота постоянная, чтобы ничего не прыгало.
                        Expanded(child: Padding(padding: EdgeInsets.only(top: 40), child: Center(child: _strip(cue, big: true)))),
                        SizedBox(
                          height: 56,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [_stepArrow(-1), _stepArrow(1)],
                          ),
                        ),
                      ],
                    ),
                    Align(alignment: Alignment.topLeft, child: _back(color: cOnInk)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stepArrow(int d) {
    return IconButton(
      tooltip: d < 0 ? ui('Предыдущая фраза') : ui('Следующая фраза'),
      icon: Icon(d < 0 ? KIcons.arrowLeft : KIcons.arrowRight, size: 24, color: cOnInk),
      onPressed: () => _step(d),
    );
  }

  Widget _strip(Cue? cue, {bool big = false}) {
    if (cue == null) return SizedBox.shrink();
    final ru = _showRu ? _ruFor(cue) : '';
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_showSr)
            PhraseWords(cue, onSelectStart: _yt.pauseVideo, onWord: (w, at) => _openWord(w, cue, at), size: 16, spacing: 5, pad: 0, center: true, color: cOnInk),
          if (ru.isNotEmpty)
            Text(
              ru,
              textAlign: TextAlign.center,
              maxLines: big ? 4 : 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                height: 1.3,
                color: cOnInk.withValues(alpha: 0.75),
              ),
            ),
        ],
      ),
    );
  }

  Widget _back({Color? color}) {
    return IconButton(
      tooltip: ui('Назад'),
      icon: Icon(Icons.arrow_back_ios_new, size: 18, color: color ?? cText),
      onPressed: () => Navigator.pop(context),
    );
  }

  // Аватарка и имя автора; у чужих роликов ведут на страницу канала.
  Widget _channel({bool avatar = true}) {
    final name = widget.video.channel;
    final row = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (avatar) ...[CreatorAvatar(name, size: 22), SizedBox(width: 7)],
        Flexible(
          child: Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 13, color: cMuted),
          ),
        ),
      ],
    );
    if (widget.video.mine) return row;
    return Semantics(
      button: true,
      label: ui('Канал {0}', [name]),
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: () {
          _yt.pauseVideo();
          openCreator(context, name);
        },
        child: Padding(padding: EdgeInsets.symmetric(vertical: 3), child: row),
      ),
    );
  }

  // Круглая аватарка автора для мобильной шапки; как и имя, ведёт на страницу канала.
  Widget _avatar() {
    final name = widget.video.channel;
    final a = CreatorAvatar(name, size: 40);
    if (widget.video.mine) return a;
    return GestureDetector(
      onTap: () {
        _yt.pauseVideo();
        openCreator(context, name);
      },
      child: a,
    );
  }

  // Кнопки листают фразы, поэтому живут на карточке фразы — сверху, чтобы не прыгать вместе с её высотой.
  // На десктопе справа от стрелок переключатель скорости; на телефоне она остаётся в настройках ролика.
  Widget _controls() {
    final steps = StepButtons(onStep: _step);
    if (MediaQuery.sizeOf(context).width < 960) return steps;
    return Row(
      children: [
        Expanded(child: steps),
        SizedBox(width: 16),
        ValueListenableBuilder(valueListenable: _rate, builder: (context, rate, _) => _speedMenu(rate)),
        SizedBox(width: 8),
        Tooltip(
          message: ui('На весь экран'),
          child: InkWell(
            customBorder: CircleBorder(),
            onTap: () => _setFull(true),
            child: Ink(
              width: 38,
              height: 38,
              decoration: ShapeDecoration(shape: CircleBorder(side: BorderSide(color: cInk.withValues(alpha: 0.16), width: 1.5))),
              child: Icon(Icons.fullscreen_rounded, size: 22, color: cInk),
            ),
          ),
        ),
      ],
    );
  }

  Widget _speedMenu(double rate, {Color color = cInk}) {
    String label(double r) => r == 1 ? '1×' : '$r×';
    final style = TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: color);
    return PopupMenuButton<double>(
      tooltip: ui('Скорость'),
      initialValue: rate,
      position: PopupMenuPosition.under,
      color: cCard,
      onSelected: (r) => _rate.value = r,
      itemBuilder: (_) => [
        for (final r in [0.5, 0.8, 1.0])
          PopupMenuItem(
            value: r,
            child: Text(label(r), style: style.copyWith(color: cText, fontSize: 15)),
          ),
      ],
      child: Container(
        height: 38,
        padding: EdgeInsets.only(left: 16, right: 10),
        decoration: ShapeDecoration(
          shape: StadiumBorder(side: BorderSide(color: color.withValues(alpha: 0.16), width: 1.5)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label(rate), style: style),
            SizedBox(width: 4),
            Icon(Icons.expand_more, size: 18, color: color),
          ],
        ),
      ),
    );
  }

  Widget _current(Cue? cue) {
    final ru = cue != null && _showRu ? _ruFor(cue) : '';
    return Material(
      color: cAccent,
      borderRadius: BorderRadius.circular(8),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(padding: EdgeInsets.fromLTRB(12, 12, 12, 0), child: _controls()),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: 68),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_sr.isEmpty && widget.video.mine)
                    Text(
                      store.myVideo(videoId)?.status == SubsStatus.failed
                          ? ui('Не удалось создать субтитры. Попробуй ещё раз в «Моих роликах».')
                          : ui('Готовим субтитры — они появятся здесь, как только будут готовы.'),
                      style: TextStyle(fontSize: 14, height: 1.45, color: cInk.withValues(alpha: 0.72)),
                    ),
                  if (_subsLoading) Center(child: KapLoader(size: 32)),
                  if (cue != null && _showSr) PhraseWords(cue, onSelectStart: _yt.pauseVideo, onWord: (w, at) => _openWord(w, cue, at)),
                  if (ru.isNotEmpty) ...[
                    SizedBox(height: 6),
                    Text(
                      ru,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                        color: cInk.withValues(alpha: 0.72),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Рекомендации под фразой: только ещё не открытые ролики.
  Widget _next() {
    final list = nextVideos(videos, widget.video);
    if (list.isEmpty) return SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            ui('Что посмотреть дальше'),
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: cText),
          ),
          SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, c) {
              final columns = c.maxWidth >= 660 ? 3 : (c.maxWidth >= 480 ? 2 : 1);
              final width = (c.maxWidth - 12 * (columns - 1)) / columns;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  for (final v in list)
                    SizedBox(
                      key: ValueKey(v.id),
                      width: width,
                      child: VideoCard(
                        v,
                        onTap: () => openVideo(context, v, replace: true),
                        onChannel: () {
                          _yt.pauseVideo();
                          openCreator(context, v.channel);
                        },
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // Кнопка «Открыть в YouTube» в шапке, как у клипов — в TikTok.
  Widget _youtubeButton() {
    return IconButton(
      tooltip: ui('Открыть в YouTube'),
      icon: Icon(KIcons.youtube, size: 22, color: cMuted),
      onPressed: () {
        _yt.pauseVideo();
        launchUrl(Uri.parse('https://www.youtube.com/watch?v=$videoId'), mode: LaunchMode.externalApplication);
      },
    );
  }

  // Шестерёнка в шапке: какие субтитры показывать и каким письмом.
  Widget _settingsButton({VoidCallback? onText}) =>
      SettingsButton(title: ui('Настройки ролика'), subtitles: true, rate: _rate, onText: onText);

  // Закреплены внизу: весь текст и сохранённые слова ролика открываются отдельными экранами.
  void _openText() {
    _push(
      SubPage(
        title: ui('Весь текст'),
        child: Transcript(sr: _sr, cur: _curN, ruFor: _showRu ? _ruFor : (_) => '', onSeek: _seek, showSr: _showSr),
      ),
    );
  }

  Widget _links() {
    return Row(
      spacing: 6,
      children: [
        if (_quiz.isNotEmpty)
          Expanded(
            child: ListenableBuilder(
              listenable: store,
              builder: (context, _) => Pill(
                ui('Задания'),
                badge: _quiz.where((s) => store.quizResult(videoId, s.title) == null).length,
                icon: KIcons.tasks,
                onTap: () => _push(
                  SubPage(
                    title: ui('Задания'),
                    child: QuizList(videoId: videoId, sections: _quiz),
                  ),
                ),
              ),
            ),
          ),
        Expanded(
          child: Pill(
            key: _wordsKey,
            ui('Слова'),
            badge: _words.length,
            icon: KIcons.wordsOn,
            onTap: () => _push(
              SubPage(
                title: ui('Словарь'),
                child: WordList(videoId: videoId, onSeek: _seek),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _push(Widget page) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        settings: RouteSettings(name: 'SubPage'),
        builder: (_) => page,
      ),
    );
  }
}

/// Экран поверх плеера: кнопка «Назад», заголовок и содержимое.
class SubPage extends StatelessWidget {
  const SubPage({super.key, required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HeaderAnchor(
              child: SizedBox(
                height: kTopBarHeight,
                child: Padding(
                  padding: EdgeInsets.only(left: 12, right: 12),
                  child: Row(
                    children: [
                      IconButton(
                        tooltip: ui('Назад'),
                        icon: Icon(Icons.arrow_back_ios_new, size: 18, color: cText),
                        onPressed: () => Navigator.pop(context),
                      ),
                      Expanded(
                        child: Text(
                          title,
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: cText),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: ConstrainedBox(constraints: BoxConstraints(maxWidth: 720), child: child),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Весь текст ролика; нажатие на фразу возвращает в плеер и включает её.
class Transcript extends StatefulWidget {
  const Transcript({
    super.key,
    required this.sr,
    required this.cur,
    required this.ruFor,
    required this.onSeek,
    this.popOnTap = true,
    this.showSr = true,
  });
  final bool showSr;
  // В боковой колонке на десктопе экран не закрываем.
  final bool popOnTap;
  final List<Cue> sr;
  final ValueListenable<int> cur;
  final String Function(Cue) ruFor;
  final void Function(double) onSeek;

  @override
  State<Transcript> createState() => _TranscriptState();
}

class _TranscriptState extends State<Transcript> {
  final _rowKeys = <int, GlobalKey>{};

  @override
  void initState() {
    super.initState();
    widget.cur.addListener(_onCur);
    _scrollToCur(Duration.zero);
  }

  @override
  void dispose() {
    widget.cur.removeListener(_onCur);
    super.dispose();
  }

  void _onCur() {
    setState(() {});
    _scrollToCur(Duration(milliseconds: 250));
  }

  void _scrollToCur(Duration duration) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = _rowKeys[widget.cur.value]?.currentContext;
      if (ctx != null) Scrollable.ensureVisible(ctx, alignment: 0.3, duration: duration);
    });
  }

  @override
  Widget build(BuildContext context) {
    final sr = widget.sr, cur = widget.cur.value;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(12, 4, 12, 12 + MediaQuery.paddingOf(context).bottom),
      child: Column(
        children: [
          for (var i = 0; i < sr.length; i++)
            InkWell(
              key: _rowKeys.putIfAbsent(i, GlobalKey.new),
              borderRadius: BorderRadius.circular(14),
              onTap: () {
                if (widget.popOnTap) Navigator.pop(context);
                widget.onSeek(sr[i].start);
              },
              child: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(color: i == cur ? cCard : null, borderRadius: BorderRadius.circular(14)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 44,
                      child: Padding(
                        padding: EdgeInsets.only(top: 2),
                        child: Text(
                          fmtTime(sr[i].start),
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: cFaint),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (widget.showSr)
                            Text(
                              store.conv(sr[i].text),
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                height: 1.35,
                                color: i == cur ? cText : cMuted,
                              ),
                            ),
                          if (widget.ruFor(sr[i]).isNotEmpty)
                            Text(widget.ruFor(sr[i]), style: TextStyle(fontSize: 13, height: 1.35, color: cMuted)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Слова, сохранённые из этого ролика; нажатие возвращает в плеер к месту, где слово прозвучало.
class WordList extends StatelessWidget {
  const WordList({super.key, required this.videoId, required this.onSeek, this.popOnTap = true});
  final bool popOnTap;
  final String videoId;
  final void Function(double) onSeek;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final list = store.words.where((w) => w.video == videoId).toList().reversed.toList();
        if (list.isEmpty) {
          return Padding(
            padding: EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Картинка декоративная: на низком экране ужимается, а не обрезает текст.
                  Flexible(child: ExcludeSemantics(child: Image.asset('assets/ill_words.png', height: 173))),
                  SizedBox(height: 16),
                  Text(
                    ui('Слова пока не добавлены'),
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: cText),
                  ),
                  SizedBox(height: 4),
                  Text(
                    ui('Нажимай на слова в субтитрах, чтобы сохранить их в словарь'),
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, height: 1.45, color: cMuted),
                  ),
                ],
              ),
            ),
          );
        }
        return ListView.separated(
          padding: EdgeInsets.fromLTRB(24, 4, 12, 12 + MediaQuery.paddingOf(context).bottom),
          itemCount: list.length,
          separatorBuilder: (_, _) => Divider(height: 1, color: cLine),
          itemBuilder: (_, i) {
            final w = list[i];
            return Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      if (popOnTap) Navigator.pop(context);
                      onSeek(w.t);
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            store.conv(w.key),
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: cText),
                          ),
                          if (w.tr.isNotEmpty)
                            Text(
                              w.tr,
                              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: cAccentText),
                            ),
                          Text(
                            store.conv(w.ctx),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 12, color: cFaint),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: ui('Удалить {0}', [w.key]),
                  icon: Icon(Icons.close, size: 18, color: cMuted),
                  onPressed: () => store.remove(w.key),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

/// Правая колонка на широком экране: задания, весь текст и слова ролика, а поверх них — карточка слова.
class VideoSidePanel extends StatefulWidget {
  const VideoSidePanel({
    super.key,
    required this.videoId,
    required this.sr,
    required this.cur,
    required this.ruFor,
    required this.onSeek,
    required this.dict,
    required this.word,
    required this.onPause,
    this.showSr = true,
    this.subsLoading = false,
    this.quiz = const [],
    this.flyTo,
    this.alignTo,
  });
  // Карточка слова поднимается до верха этого блока (если он есть на экране).
  final GlobalKey? alignTo;
  final String videoId;
  final List<Cue> sr;
  final ValueListenable<int> cur;
  final String Function(Cue) ruFor;
  final void Function(double) onSeek;
  final Map<String, dynamic> dict;
  // Слово, открытое карточкой поверх колонки; null — карточки нет.
  final ValueNotifier<(String, Cue, Rect)?> word;
  // Вкладка с заданиями ставит видео на паузу.
  final VoidCallback onPause;
  final bool showSr;
  final bool subsLoading;
  final List<QuizSection> quiz;
  final GlobalKey? flyTo;

  @override
  State<VideoSidePanel> createState() => _VideoSidePanelState();
}

class _VideoSidePanelState extends State<VideoSidePanel> {
  // Вкладка: 0 — текст, 1 — слова, 2 — задания.
  int _side = 0;

  @override
  void initState() {
    super.initState();
    widget.word.addListener(_onWord);
  }

  @override
  void dispose() {
    widget.word.removeListener(_onWord);
    _card?.remove();
    super.dispose();
  }

  // Карточка перевода плавает над страницей рядом со словом, по которому нажали.
  OverlayEntry? _card;
  static const _cardW = 320.0, _cardH = 480.0;
  final _panelKey = GlobalKey();

  void _onWord() {
    if (widget.word.value == null) {
      _card?.remove();
      _card = null;
    } else if (_card == null) {
      Overlay.of(context).insert(_card = OverlayEntry(builder: _cardBuilder));
    } else {
      _card!.markNeedsBuild();
    }
  }

  Widget _cardBuilder(BuildContext context) {
    final word = widget.word.value;
    if (word == null) return SizedBox.shrink();
    // Оверлей вложенного навигатора смещён относительно окна (сайдбар слева): считаем в его координатах.
    final box = Overlay.of(this.context).context.findRenderObject();
    final origin = box is RenderBox ? box.localToGlobal(Offset.zero) : Offset.zero;
    final area = box is RenderBox ? box.size : MediaQuery.sizeOf(context);
    // Карточка стоит внизу правой колонки, чтобы не закрывать субтитры под видео.
    final pbox = _panelKey.currentContext?.findRenderObject();
    final panel = pbox is RenderBox && pbox.attached ? (pbox.localToGlobal(Offset.zero) - origin) & pbox.size : null;
    final cardW = panel == null ? _cardW : panel.width - 24;
    final left = panel == null ? 8.0 : panel.left + 12;
    final bottom = panel == null ? 8.0 : area.height - panel.bottom + 12;
    // Верх карточки — вровень с верхом блока субтитров; кнопка остаётся внизу.
    final sbox = widget.alignTo?.currentContext?.findRenderObject();
    final top = sbox is RenderBox && sbox.attached && panel != null ? sbox.localToGlobal(Offset.zero).dy - origin.dy : null;
    final aligned = top != null && area.height - bottom - top > 220;
    return Positioned(
      left: left,
      bottom: bottom,
      top: aligned ? top : null,
      width: cardW,
      child: PointerInterceptor(
        child: TapRegion(
          onTapOutside: (_) => widget.word.value = null,
          child: Material(
            color: cCard,
            surfaceTintColor: Colors.transparent,
            elevation: 8,
            borderRadius: BorderRadius.circular(8),
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: aligned ? double.infinity : _cardH),
              child: Stack(
                children: [
                  SizedBox(
                    height: aligned ? double.infinity : null,
                    child: WordCard(
                      key: ValueKey('${word.$1}@${word.$2.start}'),
                      raw: word.$1,
                      cue: word.$2,
                      dict: widget.dict,
                      videoId: widget.videoId,
                      flyTo: widget.flyTo,
                      compact: true,
                      fill: aligned,
                      onClose: () => widget.word.value = null,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: IconButton(
                      icon: Icon(Icons.close, size: 20, color: cMuted),
                      onPressed: () => widget.word.value = null,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final videoId = widget.videoId;
    final words = store.words.where((w) => w.video == videoId).length;
    // Задания идут первой вкладкой.
    final tabs = <(int, String, IconData)>[
      if (widget.quiz.isNotEmpty) (2, ui('Задания'), KIcons.tasks),
      (0, ui('Текст'), KIcons.text),
      (1, ui('Слова'), KIcons.wordsOn),
    ];
    final tab = _side.clamp(0, tabs.length - 1);
    final Widget body = switch (tabs[tab].$1) {
      0 when widget.subsLoading => KapLoading(size: 40),
      0 => Transcript(
        sr: widget.sr,
        cur: widget.cur,
        ruFor: widget.ruFor,
        onSeek: widget.onSeek,
        popOnTap: false,
        showSr: widget.showSr,
      ),
      1 => WordList(videoId: videoId, onSeek: widget.onSeek, popOnTap: false),
      _ => QuizList(videoId: videoId, sections: widget.quiz, flat: true),
    };
    return Container(
      key: _panelKey,
      decoration: BoxDecoration(color: cCard.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(8)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: Row(
              spacing: 6,
              children: [
                for (var i = 0; i < tabs.length; i++)
                  Expanded(
                    child: Pill(
                      tabs[i].$2,
                      key: tabs[i].$1 == 1 ? widget.flyTo : null,
                      badge: tabs[i].$1 == 1 ? words : 0,
                      icon: tabs[i].$3,
                      on: i == tab,
                      onTap: () {
                        if (tabs[i].$1 == 2) widget.onPause();
                        setState(() => _side = i);
                      },
                    ),
                  ),
              ],
            ),
          ),
          // KeyedSubtree сбрасывает прокрутку при смене вкладки.
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: KeyedSubtree(key: ValueKey(tab), child: body),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Кнопки на жёлтой карточке фразы: назад, ещё раз, вперёд; [onStep] получает -1, 0 или 1.
class StepButtons extends StatelessWidget {
  const StepButtons({super.key, required this.onStep});
  final void Function(int) onStep;

  @override
  Widget build(BuildContext context) {
    Widget button(int d, IconData icon, String label, {String text = ''}) {
      return Expanded(
        child: Semantics(
          button: true,
          label: label,
          child: InkWell(
            customBorder: StadiumBorder(),
            onTap: () => onStep(d),
            child: Ink(
              height: 38,
              decoration: ShapeDecoration(
                shape: StadiumBorder(side: BorderSide(color: cInk.withValues(alpha: 0.16), width: 1.5)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: text.isEmpty ? 24 : 16, color: cInk),
                  if (text.isNotEmpty) ...[
                    SizedBox(width: 6),
                    Text(
                      text,
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: cInk),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Row(
      spacing: 6,
      children: [
        button(-1, KIcons.arrowLeft, ui('Предыдущая фраза')),
        button(0, KIcons.refresh, ui('Ещё раз'), text: ui('Ещё раз')),
        button(1, KIcons.arrowRight, ui('Следующая фраза')),
      ],
    );
  }
}

/// Шестерёнка с листом настроек: письмо (латиница/кириллица) и, для роликов, показ субтитров.
class SettingsButton extends StatelessWidget {
  const SettingsButton({super.key, required this.title, this.subtitles = false, this.rate, this.onText});
  final String title;

  /// Строка «Весь текст» (на телефоне): закрывает шторку и открывает текст.
  final VoidCallback? onText;
  final bool subtitles;

  /// Скорость воспроизведения; без неё строки «Скорость» нет.
  final ValueNotifier<double>? rate;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: title,
      icon: Icon(Icons.settings_outlined, size: 22, color: cMuted),
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        backgroundColor: cCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(8))),
        builder: (_) => ListenableBuilder(
          listenable: Listenable.merge([store, rate]),
          builder: (ctx, _) => SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(24, 20, 24, 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: cText),
                  ),
                  SizedBox(height: 8),
                  if (subtitles)
                    for (final (label, value, set) in [
                      (ui('Сербские субтитры'), store.showSr, store.setShowSr),
                      (ui('Русские субтитры'), store.showRu, store.setShowRu),
                    ])
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          label,
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: cText),
                        ),
                        value: value,
                        activeThumbColor: cOnViolet,
                        activeTrackColor: cViolet,
                        onChanged: set,
                      ),
                  if (rate case final r?)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              ui('Скорость'),
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: cText),
                            ),
                          ),
                          Pill('0.5×', on: r.value == 0.5, onTap: () => r.value = 0.5),
                          SizedBox(width: 6),
                          Pill('1×', on: r.value == 1, onTap: () => r.value = 1),
                        ],
                      ),
                    ),
                  if (onText case final open?)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(KIcons.text, size: 22, color: cMuted),
                      title: Text(
                        ui('Весь текст'),
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: cText),
                      ),
                      onTap: () {
                        Navigator.pop(ctx);
                        open();
                      },
                    ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            ui('Письмо'),
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: cText),
                          ),
                        ),
                        Pill('Lat', on: !store.cyr, onTap: () => store.setCyr(false)),
                        SizedBox(width: 6),
                        Pill('Ћир', on: store.cyr, onTap: () => store.setCyr(true)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
