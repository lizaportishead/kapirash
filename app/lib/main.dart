import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import 'add_video.dart';
import 'analytics.dart';
import 'clips_page.dart';
import 'deep_link.dart';
import 'leaderboard_page.dart';
import 'feed_page.dart';
import 'home_page.dart';
import 'icons.dart';
import 'install_banner.dart';
import 'install_io.dart' if (dart.library.js_interop) 'install_web.dart' show webSafeBottom;
import 'kap_loader.dart';
import 'auth_page.dart';
import 'auth_callback_io.dart' if (dart.library.js_interop) 'auth_callback_web.dart';
import 'my_videos_page.dart';
import 'onboarding_page.dart';
import 'player_page.dart';
import 'profile_page.dart';
import 'podcasts_page.dart';
import 'stories_page.dart';
import 'store.dart';
import 'survey_page.dart';
import 'supabase_config.dart';
import 'theme.dart';
import 'videos.dart';
import 'words_page.dart';
import 'l10n.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  captureInitialLink();
  // Пока поднимаем облако и читаем сохранённое, показываем лоадер вместо пустого экрана.
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: KapLoader(size: 96, flip: true)));
  if (supabaseKey.isNotEmpty) {
    // На вебе автодетект сессии в адресе зависает на app_links.getInitialLink, и после входа через Google сессия
    // не появляется. Поэтому на вебе обмениваем код из адреса сами.
    final init = Supabase.initialize(
      url: supabaseUrl,
      publishableKey: supabaseKey,
      // Implicit: ссылка из письма несёт токены и входит в любом браузере. С PKCE она работала только там, где просили вход
      // (проверочный код лежит в хранилище того браузера), а из Gmail открывалась в другом и снова просила почту.
      authOptions: FlutterAuthClientOptions(authFlowType: AuthFlowType.implicit, detectSessionInUri: !kIsWeb),
    );
    try {
      await init.timeout(Duration(seconds: 8));
    } catch (e) {
      debugPrint('Supabase init: $e');
      unawaited(init.then<void>((_) {}, onError: (_) {}));
    }
    try {
      final callback = webAuthCallback();
      if (callback != null) {
        try {
          await Supabase.instance.client.auth.getSessionFromUrl(callback).timeout(Duration(seconds: 15));
        } catch (e) {
          debugPrint('Auth callback: $e');
        }
        clearWebAuthCallback();
      }
      cloud = Supabase.instance.client;
    } catch (e) {
      debugPrint('Supabase client: $e');
    }
  }
  // Что бы ни случилось с сохранёнными данными или аналитикой, приложение всё равно должно открыться,
  // иначе на первом запуске лоадер крутится вечно.
  try {
    await store.load().timeout(Duration(seconds: 10));
  } catch (e) {
    debugPrint('Store load: $e');
  }
  try {
    await initAnalytics().timeout(Duration(seconds: 5));
    trackHomeScreenInstall();
    identifyUser(cloud?.auth.currentUser?.id);
  } catch (e) {
    debugPrint('Analytics: $e');
  }
  runApp(KapirasApp());
}

class KapirasApp extends StatefulWidget {
  const KapirasApp({super.key});

  @override
  State<KapirasApp> createState() => _KapirasAppState();
}

class _KapirasAppState extends State<KapirasApp> {
  bool _dark = store.dark;
  String _lang = store.lang;
  bool _onboarded = store.onboarded;
  bool _surveyDone = store.surveyDone;

  @override
  void initState() {
    super.initState();
    store.addListener(_onStore);
  }

  @override
  void dispose() {
    store.removeListener(_onStore);
    super.dispose();
  }

  // Цвета в theme.dart и тексты из ui() — глобальные, поэтому при смене темы или языка перестраиваем всё дерево,
  // включая const-виджеты и открытые поверх экраны.
  void _onStore() {
    if (store.onboarded != _onboarded) setState(() => _onboarded = store.onboarded);
    if (store.surveyDone != _surveyDone) setState(() => _surveyDone = store.surveyDone);
    if (store.dark == _dark && store.lang == _lang) return;
    setState(() {
      _dark = store.dark;
      _lang = store.lang;
    });
    void visit(Element e) {
      e.markNeedsBuild();
      e.visitChildren(visit);
    }

    context.visitChildElements(visit);
  }

  @override
  Widget build(BuildContext context) {
    // Начальный маршрут строится один раз, поэтому сам слушает store: иначе после «Готово» или «Смотреть без авторизации» экран не сменится до перезагрузки.
    Widget home() => ListenableBuilder(
      listenable: store,
      builder: (_, _) => AnimatedSwitcher(
        duration: Duration(milliseconds: 250),
        // Вход необязателен: после онбординга поверх каталога один раз зовём войти, позже — из профиля.
        // Порядок: приветствие, предложение войти (поверх), анкета, потом приложение.
        child: openedByDeepLink
            ? HomeShell()
            : !store.onboarded || (authRequested && store.user == null)
            ? (kIsWeb ? _WebStart() : OnboardingPage())
            : !store.surveyDone
            ? SurveyPage()
            : HomeShell(),
      ),
    );
    return MaterialApp(
      title: 'Kapiraš',
      debugShowCheckedModeBanner: false,
      navigatorObservers: [UrlSync.root, ...analyticsObservers()],
      theme: ThemeData(
        brightness: _dark ? Brightness.dark : Brightness.light,
        fontFamily: kFont,
        scaffoldBackgroundColor: cBg,
        hoverColor: Colors.transparent,
        colorScheme: _dark
            ? ColorScheme.dark(primary: cViolet, onPrimary: cOnViolet, surface: cCard2, onSurface: cText)
            : ColorScheme.light(primary: cViolet, onPrimary: cOnViolet, surface: cCard2, onSurface: cText),
      ),
      builder: (_, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: _dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
        child: NotificationListener<ScrollNotification>(onNotification: HeaderShadow.handle, child: child!),
      ),
      home: home(),
      // Адрес вида /#/video/<id> не должен искать маршруты по частям: всегда стартуем с главной,
      // а нужный экран откроет HomeShell по pendingLink.
      onGenerateInitialRoutes: (_) => [
        MaterialPageRoute<void>(
          settings: RouteSettings(name: '/'),
          builder: (_) => home(),
        ),
      ],
    );
  }
}

/// Старт веба: на телефоне (PWA) сначала три слайда, потом вход; на широком экране вход со слайдами сбоку.
class _WebStart extends StatefulWidget {
  const _WebStart();

  static bool slidesSeen = false;

  @override
  State<_WebStart> createState() => _WebStartState();
}

class _WebStartState extends State<_WebStart> {
  @override
  Widget build(BuildContext context) {
    // Ссылка с лендинга (/?auth) ведёт сразу на вход, минуя слайды.
    if (Uri.base.queryParameters.containsKey('auth')) _WebStart.slidesSeen = true;
    final narrow = MediaQuery.sizeOf(context).width < 1100;
    if (narrow && !_WebStart.slidesSeen && store.user == null) {
      return OnboardingPage(onDone: () => setState(() => _WebStart.slidesSeen = true));
    }
    return AuthPage(intro: true, start: true);
  }
}

/// Добавление своих роликов временно скрыто: без него нет ни кнопки «плюс», ни вкладки «Мои ролики».
const kAddVideoEnabled = false;

/// Вкладка «Рассказы» (книги) в меню; если выключить, рассказы открываются только из «Моих слов».
const kStoriesTabEnabled = true;

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  // Свёрнутое меню при наведении раскрывается поверх страницы.
  bool _navHover = false;
  final _tabN = ValueNotifier<int>(0);
  final _navKey = GlobalKey<NavigatorState>();
  int get _tab => _tabN.value;
  set _tab(int v) => _tabN.value = v;

  // В середине таббара — пустая ячейка под кнопку «плюс», поэтому индексы справа от неё сдвинуты.
  // Пока добавление скрыто, ячейки нет и сдвигать нечего.
  static const _home = 0, _feed = 1;
  static const _plus = kAddVideoEnabled ? 3 : 99;
  static const _first = kAddVideoEnabled ? 3 : 2;
  static const _stories = kStoriesTabEnabled ? _first : 99;
  static const _podcasts = _first + (kStoriesTabEnabled ? 1 : 0);
  static const _words = _podcasts + 1;
  static const _profile = _podcasts + 2;

  // Пасхалка: три быстрых тапа по вкладке «Профиль» на вебе открывают лендинг (/?landing не перекидывает вошедших обратно в приложение),
  // в мобильном приложении заново показывают онбординг.
  int _profileTaps = 0;
  DateTime _lastProfileTap = DateTime(0);

  void _select(int tab) {
    final now = DateTime.now();
    _profileTaps = tab == _profile && now.difference(_lastProfileTap) < Duration(milliseconds: 500)
        ? _profileTaps + 1
        : (tab == _profile ? 1 : 0);
    _lastProfileTap = now;
    if (_profileTaps == 3) {
      if (kIsWeb) {
        _profileTaps = 0;
        launchUrl(Uri.parse('${Uri.base.origin}/?landing'), webOnlyWindowName: '_self');
        return;
      }
      return store.replayOnboarding();
    }
    _navKey.currentState?.popUntil((r) => r.isFirst);
    setState(() => _tab = tab);
    trackScreen(_tabName(tab));
    UrlSync.setTab(_tabPath(tab));
  }

  String _tabPath(int t) => t == _feed
      ? '/feed'
      : t == _words
      ? '/words'
      : '/';

  Timer? _linkTimeout;

  /// Открывает то, с чем пришли по ссылке: вкладку или экран поверх неё. Каталог мог ещё не загрузиться, тогда ждём его.
  void _openLink(String link) {
    final seg = Uri.tryParse(link)?.pathSegments ?? const <String>[];
    if (seg.length == 1 && seg[0] == 'leaderboard') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) openLeaderboard(_navKey.currentState?.overlay?.context ?? context);
      });
      return;
    }
    BuildContext ctx() => _navKey.currentState?.overlay?.context ?? context;
    if (seg.length == 1 && (seg[0] == 'series' || seg[0] == 'all')) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        seg[0] == 'all' ? openAllVideos(ctx()) : openSeries(ctx());
      });
      return;
    }
    if (seg.length == 1 && seg[0] == 'shorts') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) openClips(ctx());
      });
      return;
    }
    if (seg.length != 2) return;
    final kind = seg[0], id = seg[1];
    // Страницы второго уровня в широкой раскладке открываются в своём навигаторе, чтобы меню слева осталось.
    bool tryOpen() {
      if (!mounted) return true;
      if (kind == 'video') {
        final v = videoById(id);
        if (v == null) return false;
        openVideo(ctx(), v);
      } else if (kind == 'topic') {
        final t = topicFromSlug(id, videos.map((v) => v.topic).where((t) => t.isNotEmpty).toSet());
        if (t == null) return false;
        openTopic(ctx(), t);
      } else if (kind == 'podcast') {
        final v = videoById(id);
        if (v == null) return false;
        openPodcast(ctx(), v);
      } else if (kind == 'story') {
        final s = stories.where((s) => s.id == id).firstOrNull;
        if (s == null) return false;
        openStory(ctx(), s);
      }
      return true;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (tryOpen()) return;
      void retry() {
        if (!tryOpen()) return;
        store.removeListener(retry);
        _linkTimeout?.cancel();
      }

      store.addListener(retry);
      _linkTimeout = Timer(Duration(seconds: 8), () => store.removeListener(retry));
    });
  }

  String _tabName(int t) => t == _home
      ? 'Home'
      : t == _feed
      ? 'Feed'
      : t == _stories
      ? 'Stories'
      : t == _podcasts
      ? 'Podcasts'
      : t == _words
      ? 'Words'
      : t == _profile
      ? 'Profile'
      : 'Tab$t';

  @override
  void initState() {
    super.initState();
    final link = pendingLink;
    pendingLink = null;
    if (link != null) {
      final seg = Uri.tryParse(link)?.pathSegments ?? const <String>[];
      final kind = seg.isEmpty ? '' : seg[0];
      _tab = kind == 'feed' || kind == 'video' || kind == 'topic' || kind == 'series' || kind == 'all' || kind == 'shorts'
          ? _feed
          : kind == 'words'
          ? _words
          : kind == 'podcast'
          ? _podcasts
          : kind == 'story' && kStoriesTabEnabled
          ? _stories
          : kind == 'leaderboard'
          ? _profile
          : _home;
      _openLink(link);
    }
    trackScreen(_tabName(_tab));
    UrlSync.setTab(_tabPath(_tab));
  }

  @override
  void dispose() {
    _linkTimeout?.cancel();
    UrlSync.setTab(null);
    super.dispose();
  }

  Future<void> _addVideo() async {
    await showAddVideo(context);
  }

  @override
  Widget build(BuildContext context) {
    // Десктоп и широкий планшет: меню слева, контент шире. Телефон: таббар снизу.
    final wide = MediaQuery.sizeOf(context).width >= 900;
    Widget buildPages() => IndexedStack(
      index: _tab,
      children: [
        HomePage(
          onVideos: () => _select(_feed),
          onStories: () => _select(_stories),
          onPodcasts: () => _select(_podcasts),
        ),
        FeedPage(),
        if (kAddVideoEnabled) MyVideosPage(),
        if (kStoriesTabEnabled) StoriesPage(),
        PodcastsPage(),
        WordsPage(),
        ProfilePage(),
      ],
    );
    if (wide) return _wideShell(buildPages);
    final pages = buildPages();
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 720),
            child: Column(
              children: [
                Expanded(child: pages),
                InstallBanner(),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          color: cBg,
          border: Border(top: BorderSide(color: cLine)),
        ),
        child: Padding(
          padding: EdgeInsets.only(bottom: kIsWeb ? webSafeBottom() : 0),
          child: NavigationBarTheme(
            data: NavigationBarThemeData(
              backgroundColor: cBg,
              indicatorColor: cAccent,
              height: 64,
              labelTextStyle: WidgetStateProperty.resolveWith(
                (s) => TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: s.contains(WidgetState.selected) ? cText : cFaint,
                ),
              ),
              iconTheme: WidgetStateProperty.resolveWith(
                (s) => IconThemeData(color: s.contains(WidgetState.selected) ? cInk : cFaint),
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                MediaQuery.removePadding(
                  context: context,
                  removeBottom: kIsWeb,
                  child: NavigationBar(
                  selectedIndex: _tab < _plus ? _tab : _tab + 1,
                  onDestinationSelected: (i) => i == _plus ? _addVideo() : _select(i < _plus ? i : i - 1),
                  destinations: [
                    NavigationDestination(
                      icon: Icon(KIcons.home),
                      selectedIcon: Icon(KIcons.homeOn),
                      label: ui('Главная'),
                    ),
                    NavigationDestination(
                      icon: Icon(KIcons.catalog),
                      selectedIcon: Icon(KIcons.catalogOn),
                      label: ui('Видео'),
                    ),
                    if (kAddVideoEnabled) ...[
                      NavigationDestination(
                        icon: Icon(KIcons.videos),
                        selectedIcon: Icon(KIcons.videosOn),
                        label: ui('Мои ролики'),
                      ),
                      ExcludeSemantics(
                        child: NavigationDestination(icon: SizedBox(width: 24, height: 24), label: ''),
                      ),
                    ],
                    if (kStoriesTabEnabled)
                      NavigationDestination(
                        icon: Icon(KIcons.stories),
                        selectedIcon: Icon(KIcons.storiesOn),
                        label: ui('Рассказы'),
                      ),
                    NavigationDestination(
                      icon: Icon(KIcons.headphones),
                      selectedIcon: Icon(KIcons.headphonesOn),
                      label: ui('Подкасты'),
                    ),
                    NavigationDestination(
                      icon: Icon(KIcons.words),
                      selectedIcon: Icon(KIcons.wordsOn),
                      label: ui('Словарь'),
                    ),
                    NavigationDestination(
                      icon: store.user == null ? Icon(KIcons.profile) : ProfileAvatar(radius: 13),
                      selectedIcon: store.user == null ? Icon(KIcons.profileOn) : ProfileAvatar(radius: 13),
                      label: ui('Профиль'),
                    ),
                  ],
                  ),
                ),
                if (kAddVideoEnabled)
                  SafeArea(
                    top: false,
                    bottom: !kIsWeb,
                    child: Semantics(
                      button: true,
                      label: ui('Добавить ролик'),
                      child: Material(
                        color: cViolet,
                        shape: CircleBorder(),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: _addVideo,
                          child: SizedBox(width: 52, height: 52, child: Icon(KIcons.plus, size: 26, color: cOnViolet)),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _wideShell(Widget Function() buildPages) {
    final stored = store.navCollapsed;
    final items = <(int, IconData, IconData, String)>[
      (_home, KIcons.home, KIcons.homeOn, ui('Главная')),
      (_feed, KIcons.catalog, KIcons.catalogOn, ui('Видео')),
      if (kAddVideoEnabled) (2, KIcons.videos, KIcons.videosOn, ui('Мои ролики')),
      if (kStoriesTabEnabled) (_stories, KIcons.stories, KIcons.storiesOn, ui('Рассказы')),
      (_podcasts, KIcons.headphones, KIcons.headphonesOn, ui('Подкасты')),
      (_words, KIcons.words, KIcons.wordsOn, ui('Словарь')),
    ];
    final profile = (_profile, KIcons.profile, KIcons.profileOn, ui('Профиль'));
    Widget item(bool collapsed, (int, IconData, IconData, String) it, {VoidCallback? onTap, Widget? avatar}) {
      final (page, icon, on, label) = it;
      final glyph = avatar != null
          ? SizedBox(width: 24, height: 24, child: avatar)
          : Icon(_tab == page ? on : icon, size: 24, color: _tab == page ? cInk : cMuted);
      final button = Padding(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        child: Material(
          color: _tab == page ? cAccent : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap ?? () {
              if (_navHover) setState(() => _navHover = false);
              _select(page);
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: collapsed ? Center(child: glyph) : Row(
                children: [
                  glyph,
                  SizedBox(width: 16),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: _tab == page ? FontWeight.w700 : FontWeight.w500,
                      color: _tab == page ? cText : cMuted,
                    ),
                  ),
                  if (page == _words) ...[
                    Spacer(),
                    ListenableBuilder(
                      listenable: store,
                      builder: (_, _) => store.words.isEmpty
                          ? SizedBox.shrink()
                          : Container(
                              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(color: cViolet, borderRadius: BorderRadius.circular(10)),
                              child: Text(
                                '${store.words.length}',
                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: cOnViolet),
                              ),
                            ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      );
      // Свёрнутый пункт без подписи — название всплывает при наведении.
      return collapsed ? Tooltip(message: label, child: button) : button;
    }

    Widget toggle(bool collapsed) => IconButton(
      tooltip: ui(collapsed ? 'Развернуть меню' : 'Свернуть меню'),
      icon: CustomPaint(size: Size(22, 22), painter: _SidebarIconPainter(cMuted, pointRight: collapsed)),
      onPressed: () => setState(() {
        _navHover = false;
        store.setNavCollapsed(!stored);
      }),
    );

    Widget sidebar(bool collapsed) => Container(
            width: collapsed ? 76 : 260,
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              border: Border(right: BorderSide(color: cLine)),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Высота совпадает с PageTitle и шапками страниц справа.
                  SizedBox(
                    height: kTopBarHeight,
                    child: collapsed ? null : Padding(
                      padding: EdgeInsets.only(left: 28, right: 12),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text.rich(
                          TextSpan(
                            text: brandName,
                            children: [
                              TextSpan(
                                text: '?',
                                style: TextStyle(color: cAccent),
                              ),
                            ],
                          ),
                          style: TextStyle(
                            fontSize: 22.5,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.75,
                            color: cViolet,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Divider(height: 1, color: cLine),
                  SizedBox(height: 12),
                  for (final it in items) item(collapsed, it),
                  if (kAddVideoEnabled && collapsed)
                    Padding(
                      padding: EdgeInsets.only(top: 16),
                      child: Center(
                        child: IconButton.filled(
                          tooltip: ui('Добавить ролик'),
                          onPressed: _addVideo,
                          style: IconButton.styleFrom(backgroundColor: cViolet, foregroundColor: cOnViolet),
                          icon: Icon(KIcons.plus),
                        ),
                      ),
                    )
                  else if (kAddVideoEnabled)
                    Padding(
                      padding: EdgeInsets.fromLTRB(12, 16, 12, 0),
                      child: FilledButton.icon(
                        onPressed: _addVideo,
                        style: FilledButton.styleFrom(backgroundColor: cViolet, foregroundColor: cOnViolet),
                        icon: Icon(KIcons.plus),
                        label: Text(ui('Добавить ролик')),
                      ),
                    ),
                  Spacer(),
                  // Стрелка сворачивания внизу: наверху она стояла вплотную к «Назад» открытой страницы.
                  if (collapsed) ...[
                    Center(child: toggle(true)),
                    SizedBox(height: 4),
                    item(collapsed, profile, avatar: store.user == null ? null : ProfileAvatar(radius: 12)),
                  ] else
                    Row(
                      children: [
                        Expanded(child: item(collapsed, profile, avatar: store.user == null ? null : ProfileAvatar(radius: 12))),
                        Padding(padding: EdgeInsets.only(right: 12), child: toggle(false)),
                      ],
                    ),
                  SizedBox(height: 12),
                ],
              ),
            ),
          );

    final content = Expanded(
            child: SafeArea(
              // Свой навигатор: страницы второго уровня открываются здесь, а сайдбар остаётся на месте.
              // Поля и ширину держат только вкладки; открытые поверх страницы занимают всю область, и их шапка идёт на всю ширину.
              child: Navigator(
                key: _navKey,
                observers: [UrlSync.nested, ...analyticsObservers()],
                onGenerateRoute: (_) => MaterialPageRoute<void>(
                  builder: (_) => Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 1200),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 28),
                        child: ValueListenableBuilder<int>(valueListenable: _tabN, builder: (_, _, _) => buildPages()),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );

    return Scaffold(
      body: Stack(
        children: [
          Row(
            children: [
              stored ? MouseRegion(onEnter: (_) => setState(() => _navHover = true), child: sidebar(true)) : sidebar(false),
              content,
            ],
          ),
          if (stored && _navHover)
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: MouseRegion(
                onExit: (_) => setState(() => _navHover = false),
                child: Material(
                  elevation: 12,
                  shadowColor: Colors.black38,
                  child: sidebar(false),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Иконка панели: скруглённый квадрат, вертикальная перегородка и шеврон в левой части.
class _SidebarIconPainter extends CustomPainter {
  _SidebarIconPainter(this.color, {required this.pointRight});
  final Color color;
  final bool pointRight;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final w = size.width, h = size.height;
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(1, 1, w - 2, h - 2), Radius.circular(w * 0.22)), p);
    final dx = w * 0.4;
    canvas.drawLine(Offset(dx, 1), Offset(dx, h - 1), p);
    final cx = dx / 2, cy = h / 2, a = w * 0.11;
    final path = Path();
    if (pointRight) {
      path..moveTo(cx - a / 2, cy - a * 1.2)..lineTo(cx + a / 2, cy)..lineTo(cx - a / 2, cy + a * 1.2);
    } else {
      path..moveTo(cx + a / 2, cy - a * 1.2)..lineTo(cx - a / 2, cy)..lineTo(cx + a / 2, cy + a * 1.2);
    }
    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(_SidebarIconPainter o) => o.color != color || o.pointRight != pointRight;
}
