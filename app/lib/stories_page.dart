import 'dart:convert';

import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'package:flutter/services.dart';

import 'add_story.dart';
import 'collection_page.dart';
import 'deep_link.dart';
import 'feed_page.dart' show SectionHeader;
import 'fav_button.dart';
import 'icons.dart';
import 'phrase.dart';
import 'player_page.dart' show SubPage;
import 'quiz_page.dart';
import 'store.dart';
import 'story_import.dart';
import 'subs.dart';
import 'theme.dart';
import 'player_page.dart' show SettingsButton;
import 'video_card.dart' show LikeButton, StarOnCover;
import 'l10n.dart';

/// Рассказ в читалке. [asset] — имя файлов в assets без расширения; у рассказов-заглушек его нет.
class Story {
  const Story({
    required this.id,
    required this.title,
    required this.author,
    this.blurb = '',
    this.level = '',
    this.asset,
    this.source = '',
    this.landscape = false,
    this.topic = '',
    this.mine = false,
    this.body,
    this.dictRu,
    this.dictEn,
    this.status = 'ready',
  });
  final String id, title, author, blurb, level, source;
  // Свой рассказ владельца из облака: текст и словарь лежат в самом объекте, а не в assets.
  final bool mine;
  final String? body;
  final Map<String, dynamic>? dictRu, dictEn;
  final String status;
  // Тема для секций на странице рассказов (по-русски, как у видео; перевод — topicLabel).
  final String topic;
  final String? asset;
  // Горизонтальная обложка: на развороте тянется на всю ширину листа, лишнее по высоте обрезается.
  final bool landscape;

  bool get ready => asset != null;

  // Слова из рассказа в «Моих словах» помнят его по этому id.
  String get wordKey => 'story:$id';
}

const _builtInStories = [
  Story(
    id: 'na-salteru',
    title: 'Na šalteru',
    author: 'Kapiraš',
    blurb:
        'Ana želi da produži boravak u Srbiji, ali na šalteru joj uvek nešto nedostaje: '
        'potvrda o taksi, prijava adrese, pa i štampani papir.',
    level: 'A2',
    asset: 'story_na_salteru',
    topic: 'Жизнь в Сербии',
    landscape: true,
  ),
  Story(
    id: 'otvaranje-racuna',
    title: 'Otvaranje računa',
    author: 'Kapiraš',
    blurb:
        'Marko u banci otvara dinarski i devizni račun, pita za proviziju, karticu i plaćanje računa '
        'preko aplikacije.',
    level: 'A2',
    asset: 'story_otvaranje_racuna',
    topic: 'Жизнь в Сербии',
    landscape: true,
  ),
  Story(
    id: 'novi-stan',
    title: 'Novi stan',
    author: 'Kapiraš',
    blurb:
        'Katarina i Dimitrije traže stan u Nišu: razgledanje sa vlasnikom, zakup, kaucija, komunalije '
        'i pitanje ko plaća popravke.',
    level: 'A2',
    asset: 'story_novi_stan',
    topic: 'Жизнь в Сербии',
    landscape: true,
  ),
  Story(
    id: 'kod-lekara',
    title: 'Kod lekara',
    author: 'Kapiraš',
    blurb: 'Sofija se razbolela: razgovor sa izabranim lekarom, recept, bolovanje i odlazak u apoteku.',
    level: 'A2',
    asset: 'story_kod_lekara',
    topic: 'Жизнь в Сербии',
    landscape: true,
  ),
  Story(
    id: 'razgovor-za-posao',
    title: 'Razgovor za posao',
    author: 'Kapiraš',
    blurb:
        'Luka na razgovoru u beogradskoj IT firmi objašnjava svoje iskustvo, pita za platu, rad od kuće '
        'i radnu dozvolu.',
    level: 'B1',
    asset: 'story_razgovor_za_posao',
    topic: 'Жизнь в Сербии',
    landscape: true,
  ),
  Story(
    id: 'na-pijaci',
    title: 'Na pijaci',
    author: 'Kapiraš',
    blurb: 'Subotnje jutro na pijaci: Milica kupuje paradajz, sir i jagode, cenka se i razgovara sa prodavcima.',
    level: 'A2',
    asset: 'story_na_pijaci',
    topic: 'Жизнь в Сербии',
    landscape: true,
  ),
  Story(
    id: 'u-restoranu',
    title: 'U restoranu',
    author: 'Kapiraš',
    blurb:
        'Jelena i Tomas večeraju u Zemunu: jelovnik, ćevapi i pljeskavica, račun i pitanje koliko je '
        'pristojna napojnica.',
    level: 'A2',
    asset: 'story_u_restoranu',
    topic: 'Жизнь в Сербии',
    landscape: true,
  ),
  Story(
    id: 'slava-kod-komsija',
    title: 'Slava kod komšija',
    author: 'Kapiraš',
    blurb:
        'Olga se na stepeništu susreće sa komšijom koji je poziva na slavu, pa upoznaje običaje: '
        'slavski kolač, rakiju i „živeli“.',
    level: 'B1',
    asset: 'story_slava_kod_komsija',
    topic: 'Жизнь в Сербии',
    landscape: true,
  ),
  Story(
    id: 'setnja-sa-psom',
    title: 'Šetnja sa psom',
    author: 'Kapiraš',
    blurb:
        'Ivana izvodi psa Rikija u park i upoznaje komšije: gde pas sme bez povodca, '
        'kome treba kesica i kod kog veterinara se čip stavlja.',
    level: 'A2',
    asset: 'story_setnja_sa_psom',
    topic: 'Жизнь в Сербии',
    landscape: true,
  ),
  Story(
    id: 'na-decjem-igralistu',
    title: 'Na dečjem igralištu',
    author: 'Kapiraš',
    blurb:
        'Marina sa sinom Lukom na igralištu upoznaje Jelenu: razgovor o vrtiću i pripremnoj grupi, '
        'lopatica u pesku, ogrebano koleno i poziv na rođendan.',
    level: 'A2',
    asset: 'story_na_decjem_igralistu',
    topic: 'Жизнь в Сербии',
    landscape: true,
  ),
  Story(
    id: 'crvene-cipele',
    title: 'Crvene cipele',
    author: 'Hans Kristijan Andersen',
    blurb:
        'Priča za decu H. K. Andersena o devojčici Karin koja je silno htela crvene cipele, '
        'a kad ih je dobila više nije mogla da ih skine već je morala u njima zauvek da pleše.',
    level: 'B1',
    asset: 'story_crvene_cipele',
    topic: 'Классика',
  ),
  Story(
    id: 'princeza-na-zrnu-grasku',
    title: 'Princeza na zrnu graška',
    author: 'Hans Kristijan Andersen',
    blurb:
        'Kratka bajka o princu koji traži pravu princezu: kad jedne olujne noći neko zakuca na vrata, '
        'kraljica pod dvadeset dušeka stavlja zrno graška da to proveri.',
    level: 'B1',
    asset: 'story_princeza_na_zrnu_grasku',
    topic: 'Классика',
    source:
        'Hans Kristijan Andersen, Bajke, prevod Đido (1888), preuzeto sa sr.wikisource.org; tekst prenet u latinicu',
  ),
  Story(
    id: 'u-cara-trojana-kozje-usi',
    title: 'U cara Trojana kozje uši',
    author: 'Narodna priča (Vuk Karadžić)',
    blurb:
        'Car Trojan ima kozje uši i seče svakog berberina koji ih vidi, a berberski momak nosi tajnu '
        'dok je ne poveri zemlji – iz jame ipak izraste zova.',
    level: 'B1',
    asset: 'story_u_cara_trojana_kozje_usi',
    topic: 'Народные сказки',
    source: 'Vuk Stef. Karadžić, Srpske narodne pripovijetke (1870), preuzeto sa sr.wikisource.org; tekst prenet u latinicu',
  ),
  Story(
    id: 'kako-su-radile',
    title: 'Kako su radile onako su i prošle',
    author: 'Narodna priča (Vuk Karadžić)',
    blurb:
        'Dobru pastorku maćeha otera od kuće, a ona kod ale pomaže i dobija sanduk dukata; '
        'maćehina rođena kći se vraća s ništa manje nego što je zaslužila.',
    level: 'B1',
    asset: 'story_kako_su_radile_onako_su_i_prosle',
    topic: 'Народные сказки',
    source: 'Vuk Stef. Karadžić, Srpske narodne pripovijetke (1870), preuzeto sa sr.wikisource.org; tekst prenet u latinicu',
  ),
  Story(
    id: 'prava-se-muka-ne-da-sakriti',
    title: 'Prava se muka ne da sakriti',
    author: 'Narodna priča (Vuk Karadžić)',
    blurb:
        'Sluga dobija samo novčić za godinu dana službe i baca ga u vodu da vidi da li ga je zaslužio – '
        'a novčić, pretvoren u mačka, na kraju mu donosi pravo bogatstvo.',
    level: 'B2',
    asset: 'story_prava_se_muka_ne_da_sakriti',
    topic: 'Народные сказки',
    source: 'Vuk Stef. Karadžić, Srpske narodne pripovijetke (1870), preuzeto sa sr.wikisource.org; tekst prenet u latinicu',
  ),
  Story(
    id: 'medved-svinja-i-lisica',
    title: 'Međed, svinja i lisica',
    author: 'Narodna priča (Vuk Karadžić)',
    blurb:
        'Međed, svinja i lisica zajedno siju i žanju pšenicu, ali kad treba da je podele, '
        'međed prevari lisicu – a ona se sveti na svoj način.',
    level: 'B1',
    asset: 'story_medved_svinja_i_lisica',
    topic: 'Народные сказки',
    source: 'Vuk Stef. Karadžić, Srpske narodne pripovijetke (1870), preuzeto sa sr.wikisource.org; tekst prenet u latinicu',
  ),
  Story(
    id: 'dva-novca',
    title: 'Dva novca',
    author: 'Narodna priča (Vuk Karadžić)',
    blurb:
        'Dva čoveka zamene vreće – jedan donosi mahovinu umesto vune, drugi šišarice umesto oraha – '
        'pa se dugo sudare oko dva novca duga, sve dok ne dođe do neobične poente.',
    level: 'B2',
    asset: 'story_dva_novca',
    topic: 'Народные сказки',
    source: 'Vuk Stef. Karadžić, Srpske narodne pripovijetke (1870), preuzeto sa sr.wikisource.org; tekst prenet u latinicu',
  ),
  Story(
    id: 'djavo-i-njegov-segrt',
    title: 'Đavo i njegov šegrt',
    author: 'Narodna priča (Vuk Karadžić)',
    blurb:
        'Dečak ode u svet da nauči zanat, ali mu se za majstora ponudi đavo u zelenim haljinama '
        'i odvede ga na dno vode.',
    level: 'B2',
    asset: 'story_djavo_i_njegov_segrt',
    topic: 'Народные сказки',
    source: 'Vuk Stef. Karadžić, Srpske narodne pripovijetke (1870), preuzeto sa sr.wikisource.org; tekst prenet u latinicu',
  ),
  Story(
    id: 'opet-maceha-i-pastorka',
    title: 'Opet maćeha i pastorka',
    author: 'Narodna priča (Vuk Karadžić)',
    blurb:
        'Maćeha tera muža da odvede decu u planinu; deca beleže put pepelom, ali ih '
        'sledeća noć dovodi u neobičnu opasnost.',
    level: 'B2',
    asset: 'story_opet_maceha_i_pastorka',
    topic: 'Народные сказки',
    source: 'Vuk Stef. Karadžić, Srpske narodne pripovijetke (1870), preuzeto sa sr.wikisource.org; tekst prenet u latinicu',
  ),
  Story(
    id: 'slava',
    title: 'Slava',
    author: 'Radoje Domanović',
    blurb:
        'Jedne kišne jeseni pripovedač na putu kući sreće malog Mijata, pastira, i otkriva '
        'kako njegova porodica proslavlja slavu uprkos oskudici.',
    level: 'C1',
    asset: 'story_slava',
    topic: 'Классика',
    source: 'Radoje Domanović, Slava (1903), preuzeto sa sr.wikisource.org (domanovic.org); tekst prenet u latinicu',
  ),
  Story(
    id: 'snezna-kraljica',
    title: 'Snežna kraljica',
    author: 'Hans Kristijan Andersen',
    blurb:
        'Bajka H. K. Andersena u sedam priča: komadić đavoljeg ogledala zalazi dečaku Kaju u oko i srce, '
        'Snežna kraljica ga odvodi u svoje ledeno carstvo, a mala Gerda kreće da ga potraži. '
        'Za sada je dostupan samo početak bajke, ostatak stiže uskoro.',
    level: 'B2',
    asset: 'story_snezna_kraljica',
    topic: 'Классика',
  ),
  Story(
    id: 'staklena-kula',
    title: 'Staklena kula',
    author: 'Klod Ironić',
    blurb:
        'Priča o devojci Ilzi koja je da bi spasla bolesnog oca otišla u staklenu kulu veštice Prelje, '
        'gde se prede ljudske sudbine, i čistom pesmom razbila njenu čaroliju.',
    level: 'B1',
    asset: 'story_staklena_kula',
    topic: 'Современные рассказы',
  ),
  Story(
    id: 'ogledalo-bez-odsjaja',
    title: 'Ogledalo bez odsjaja',
    author: 'Klod Ironić',
    blurb:
        'Psihološki detektiv: inspektor Marko istražuje nestanak slikarke Sofije iz zaključane vile '
        'i pod ultraljubičastim svetlom otkriva istinu o njenom mužu.',
    level: 'B2',
    asset: 'story_ogledalo_bez_odsjaja',
    topic: 'Современные рассказы',
  ),
  Story(
    id: 'tkacica-zaboravljenih-snova',
    title: 'Tkačica zaboravljenih snova',
    author: 'Klod Ironić',
    blurb:
        'Priča o mladiću Radovanu koji je otišao u pećinu tkačice Morane da zaboravi bol za izgubljenim bratom, '
        'ali je shvatio da je bol cena ljubavi.',
    level: 'B1',
    asset: 'story_tkacica_zaboravljenih_snova',
    topic: 'Современные рассказы',
  ),
  Story(
    id: 'poslednje-eho',
    title: 'Poslednje eho sa planete Aeron',
    author: 'Klod Ironić',
    blurb:
        'Naučnofantastična priča o ksenoarheologu Viktoru Lazareviću koji na izumrloj planeti Aeron '
        'pronalazi oca zarobljenog u kristalu sećanja i mora da odluči da li da ga vrati kući.',
    level: 'B2',
    asset: 'story_poslednje_eho',
    topic: 'Современные рассказы',
  ),
];

/// Встроенные рассказы плюс свои из облака (если вошёл владелец).
List<Story> stories = [..._builtInStories];
final storiesRev = ValueNotifier<int>(0);
const kMyTopic = 'Мои тексты';

/// Подтягивает свои рассказы из таблицы my_stories; у остальных пользователей таблица пуста или недоступна.
Future<void> loadMyStories() async {
  final db = cloud;
  if (db == null || !canAddStory) return;
  try {
    final rows = await db.from('my_stories').select().order('created_at', ascending: false);
    final mine = [
      for (final r in rows as List)
        Story(
          id: 'my-${r['id']}',
          title: r['title'] as String,
          author: (r['author'] as String).isEmpty ? ui('Мой текст') : r['author'] as String,
          level: r['level'] as String,
          asset: 'my_${r['id']}',
          topic: kMyTopic,
          mine: true,
          body: r['body'] as String,
          dictRu: Map<String, dynamic>.from(r['dict'] as Map),
          dictEn: r['dict_en'] == null ? null : Map<String, dynamic>.from(r['dict_en'] as Map),
          status: r['status'] as String,
          blurb: _blurb(r['body'] as String),
        ),
    ];
    stories = [...mine, ..._builtInStories];
    storiesRev.value++;
  } catch (_) {}
}

// Начало текста без названий глав.
String _blurb(String body) {
  final p = body.split('\n\n').firstWhere((p) => !p.startsWith(kHeading), orElse: () => '');
  return p.length > 160 ? '${p.substring(0, 160)}…' : p;
}

Future<void> deleteMyStory(Story s) async {
  await cloud!.from('my_stories').delete().eq('id', s.id.substring(3));
  await loadMyStories();
}

/// Текст рассказа: свой — из памяти, встроенный — из assets.
Future<String> storyText(Story s) async => s.body ?? await rootBundle.loadString('assets/${s.asset}.txt');

/// Словарь рассказа; у своего может быть пустым, пока Claude не обработал заявку.
Future<Map<String, dynamic>> storyDict(Story s) async {
  // Свой рассказ переведён на один язык; если сейчас выбран другой, показываем что есть.
  if (s.mine) {
    final ru = s.dictRu ?? {}, en = s.dictEn ?? {};
    return store.lang == 'en' ? (en.isEmpty ? ru : en) : (ru.isEmpty ? en : ru);
  }
  return jsonDecode(await store.assetText('${s.asset}.dict.json', en: '${s.asset}.dict.en.json'))
      as Map<String, dynamic>;
}

Widget storyCoverImage(Story s, {BoxFit fit = BoxFit.cover, double? width}) => Image.asset(
  'assets/${s.asset}.png',
  fit: fit,
  width: width,
  errorBuilder: (_, _, _) => ColoredBox(
    color: cCard2,
    child: Center(child: Icon(KIcons.stories, size: 36, color: cFaint)),
  ),
);

Story? storyById(String wordKey) {
  for (final s in stories) {
    if (s.wordKey == wordKey) return s;
  }
  return null;
}

/// Номер страницы читалки, на которой встречается [sentence]; 0 — не нашлось.
int storyPageOf(String text, String sentence) {
  String norm(String s) => s.split(RegExp(r'\s+')).map(cleanWord).where((w) => w.isNotEmpty).join(' ').toLowerCase();
  final pages = _StoryReaderState._paginate(text), target = norm(sentence);
  return 1 + pages.indexWhere((p) => norm(p.expand((para) => para).map((t) => t.word).join(' ')).contains(target));
}

/// Открывает читалку поверх таббара; [page] — страница, на которой слово было сохранено.
void openStory(BuildContext context, Story s, {int? page}) {
  if (!s.ready) return;
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      settings: urlSettings('StoryReader', '/story/${s.id}'),
      builder: (_) => StoryReader(story: s, page: page),
    ),
  );
}

class StoriesPage extends StatefulWidget {
  const StoriesPage({super.key});

  @override
  State<StoriesPage> createState() => _StoriesPageState();
}

class _StoriesPageState extends State<StoriesPage> {
  @override
  void initState() {
    super.initState();
    loadMyStories();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<int>(
    valueListenable: storiesRev,
    builder: (context, _, _) => _body(context),
  );

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PageTitle(
          ui('Рассказы'),
          actions: [
            if (canAddStory)
              IconButton(
                tooltip: ui('Добавить рассказ'),
                icon: Icon(Icons.add_rounded, size: 26, color: cText),
                onPressed: () => showAddStory(context),
              ),
            FavIconButton(scope: FavScope.stories, onPressed: () => _openCollection(context, searchHint: null)),
            IconButton(
              tooltip: ui('Поиск'),
              icon: Icon(KIcons.search, size: 24, color: cText),
              onPressed: () => _openCollection(context, searchHint: ui('Поиск по рассказам')),
            ),
          ],
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (_, box) {
              const pad = 16.0, gap = 16.0;
              final topics = <String>[];
              for (final s in stories) {
                if (s.topic.isNotEmpty && !topics.contains(s.topic)) topics.add(s.topic);
              }
              // На широком экране — сетка вертикальных карточек, на телефоне — список.
              final wide = box.maxWidth >= 640;
              final cols = ((box.maxWidth - 2 * pad + gap) / (190 + gap)).floor().clamp(2, 7);
              final cardW = (box.maxWidth - 2 * pad - gap * (cols - 1)) / cols;
              Widget section(String topic) {
                final list = [
                  for (final s in stories)
                    if (s.topic == topic) s,
                ];
                final rows = (list.length / cols).ceil();
                return Padding(
                  padding: EdgeInsets.only(bottom: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SectionHeader(topicLabel(topic)),
                      if (!wide)
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: pad),
                          child: Column(
                            children: [
                              for (var i = 0; i < list.length; i++) ...[
                                if (i > 0) SizedBox(height: gap),
                                _StoryCard(list[i]),
                              ],
                            ],
                          ),
                        )
                      else
                        // Высота карточки — по содержимому (квадратная обложка + текст), без пустоты снизу.
                        for (var r = 0; r < rows; r++)
                          Padding(
                            padding: EdgeInsets.fromLTRB(pad, r > 0 ? gap : 0, pad, 0),
                            child: IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  for (var c = 0; c < cols; c++) ...[
                                    if (c > 0) SizedBox(width: gap),
                                    SizedBox(
                                      width: cardW,
                                      child: r * cols + c < list.length
                                          ? _StoryCard(list[r * cols + c], vertical: true)
                                          : null,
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

              return ListView(padding: EdgeInsets.only(bottom: 16), children: [for (final t in topics) section(t)]);
            },
          ),
        ),
      ],
    );
  }
}

void _openCollection(BuildContext context, {required String? searchHint}) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      settings: RouteSettings(name: 'CollectionPage'),
      builder: (_) => CollectionPage<Story>(
        title: ui('Избранные рассказы'),
        icon: KIcons.stories,
        items: [
          for (final s in stories)
            if (s.ready) s,
        ],
        likeId: (s) => s.wordKey,
        text: (s) => '${s.title} ${s.author}',
        tile: (s) => _StoryCard(s),
        searchHint: searchHint,
        emptyLiked: ui('Добавляй в избранное рассказы, которые хочешь прочитать позже. Они появятся тут.'),
      ),
    ),
  );
}

Future<void> _confirmDelete(BuildContext context, Story s) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(ui('Удалить рассказ?')),
      content: Text(store.conv(s.title)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c, false), child: Text(ui('Отмена'))),
        TextButton(onPressed: () => Navigator.pop(c, true), child: Text(ui('Удалить'))),
      ],
    ),
  );
  if (ok == true) await deleteMyStory(s);
}

final _pageCounts = <String, Future<int>>{};

/// Число страниц текста рассказа (без обложки); считаем один раз на рассказ.
Future<int> _storyPages(Story s) => _pageCounts.putIfAbsent(s.id, () async {
  try {
    final text = await storyText(s);
    return _StoryReaderState._paginate(text).length;
  } catch (_) {
    return 0;
  }
});

class _PageCount extends StatelessWidget {
  const _PageCount(this.story, {this.inline = false});
  final Story story;
  final bool inline;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<int>(
      future: _storyPages(story),
      builder: (_, snap) {
        final n = snap.data ?? 0;
        if (n == 0) return SizedBox.shrink();
        return Padding(
          padding: EdgeInsets.only(top: inline ? 0 : 4),
          child: Text(ui('{0} стр.', [n]), style: TextStyle(fontSize: 13, color: cMuted)),
        );
      },
    );
  }
}

/// Тонкая шкала прочитанного по нижнему краю обложки, как у ролика; видна, только если рассказ начат
/// (позиция — номер страницы, 0 — обложка).
class _StoryProgress extends StatelessWidget {
  const _StoryProgress(this.story);
  final Story story;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (_, _) {
        final at = store.positionOf(story.wordKey)?.toInt() ?? 0;
        if (at <= 0) return SizedBox.shrink();
        return FutureBuilder<int>(
          future: _storyPages(story),
          builder: (_, snap) {
            final n = snap.data ?? 0;
            if (n == 0) return SizedBox.shrink();
            // Страницы: обложка, n страниц текста, финальный экран.
            final value = (at / (n + 1)).clamp(0.0, 1.0);
            return LinearProgressIndicator(
              value: value < 0.04 ? 0.04 : value,
              minHeight: 4,
              color: cViolet,
              backgroundColor: cOnInk.withValues(alpha: 0.35),
            );
          },
        );
      },
    );
  }
}

/// Карточка рассказа для других экранов (общее «Избранное»).
Widget storyTile(Story s) => _StoryCard(s);

class _StoryCard extends StatelessWidget {
  const _StoryCard(this.story, {this.vertical = false});
  final Story story;
  final bool vertical;

  @override
  Widget build(BuildContext context) {
    final ready = story.ready;
    if (vertical) return _vertical(context, ready);
    final body = Padding(
      padding: EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 100,
              height: 100,
              child: ready
                  ? Stack(
                      fit: StackFit.expand,
                      children: [
                        ExcludeSemantics(
                          child: storyCoverImage(story),
                        ),
                        Positioned(left: 0, right: 0, bottom: 0, child: _StoryProgress(story)),
                      ],
                    )
                  : ColoredBox(
                      color: cCard2,
                      child: Icon(KIcons.stories, size: 36, color: cFaint),
                    ),
            ),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 2),
                Padding(
                  padding: EdgeInsets.only(right: ready ? 44 : 0),
                  child: Text(
                    store.conv(story.title),
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, height: 1.3, color: cText),
                  ),
                ),
                SizedBox(height: 4),
                Padding(
                  padding: EdgeInsets.only(right: ready ? 44 : 0),
                  child: Text(story.author, style: TextStyle(fontSize: 13, color: cText)),
                ),
                if (ready) _meta(),
                SizedBox(height: 8),
                if (!ready)
                  Text(
                    ui('Скоро'),
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: cFaint),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
    if (!ready) {
      // Заглушка: не нажимается и приглушена.
      return Semantics(
        label: ui('{0}, скоро', [story.title]),
        child: ExcludeSemantics(
          child: Opacity(
            opacity: 0.55,
            child: Material(color: cCard, borderRadius: BorderRadius.circular(8), child: body),
          ),
        ),
      );
    }
    return Lift(
      child: Material(
        color: cCard,
        borderRadius: BorderRadius.circular(8),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            InkWell(
              onTap: () => openStory(context, story),
              onLongPress: story.mine ? () => _confirmDelete(context, story) : null,
              child: body,
            ),
            Positioned(top: 4, right: 4, child: _StoryStar(story, onCover: false)),
          ],
        ),
      ),
    );
  }

  /// Сложность и число страниц в одну строку.
  Widget _meta() => Padding(
    padding: EdgeInsets.only(top: 4),
    child: Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 12,
      children: [
        if (story.level.isNotEmpty) DifficultyLabel(story.level),
        _PageCount(story, inline: true),
        if (story.mine && story.status != 'ready')
          Text(ui('Словарик готовится'), style: TextStyle(fontSize: 13, color: cViolet)),
      ],
    ),
  );

  /// Карточка для сетки: вертикальная обложка сверху, под ней название, автор и уровень.
  Widget _vertical(BuildContext context, bool ready) {
    final body = Padding(
      padding: EdgeInsets.all(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(
              aspectRatio: 1,
              child: ready
                  ? Stack(
                      fit: StackFit.expand,
                      children: [
                        ExcludeSemantics(
                          child: storyCoverImage(story),
                        ),
                        Positioned(left: 0, right: 0, bottom: 0, child: _StoryProgress(story)),
                      ],
                    )
                  : ColoredBox(
                      color: cCard2,
                      child: Icon(KIcons.stories, size: 36, color: cFaint),
                    ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(8, 12, 8, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  store.conv(story.title),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, height: 1.3, color: cText),
                ),
                SizedBox(height: 4),
                Text(
                  story.author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 13, color: cText),
                ),
                if (ready) _meta(),
                if (!ready)
                  Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Text(
                      ui('Скоро'),
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: cFaint),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
    if (!ready) {
      return Semantics(
        label: ui('{0}, скоро', [story.title]),
        child: ExcludeSemantics(
          child: Opacity(
            opacity: 0.55,
            child: Material(color: cCard, borderRadius: BorderRadius.circular(8), child: body),
          ),
        ),
      );
    }
    return Lift(
      child: Material(
        color: cCard,
        borderRadius: BorderRadius.circular(8),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            InkWell(
              onTap: () => openStory(context, story),
              onLongPress: story.mine ? () => _confirmDelete(context, story) : null,
              child: body,
            ),
            Positioned(top: 8, right: 8, child: _StoryStar(story, onCover: true)),
          ],
        ),
      ),
    );
  }
}

/// Одно слово текста и предложение, в котором оно стоит, — его покажем в карточке слова.
class _Token {
  const _Token(this.word, this.sentence, {this.heading = false});
  final String word, sentence;
  final bool heading;
}

class StoryReader extends StatefulWidget {
  const StoryReader({super.key, required this.story, this.page});
  final Story story;
  // null — продолжить с места, где остановились.
  final int? page;

  @override
  State<StoryReader> createState() => _StoryReaderState();
}

class _StoryReaderState extends State<StoryReader> {
  // Страницы текста: на каждой несколько абзацев, а каждый абзац — список слов с предложениями.
  List<List<List<_Token>>> _pages = [];
  Map<String, dynamic> _dict = {};
  late PageController _ctl;
  final _oldCtls = <PageController>[];
  // Разворот на широком экране: _i — левая (чётная) страница.
  bool? _wasWide;
  late int _i = widget.page ?? store.positionOf(widget.story.wordKey)?.toInt() ?? 0;
  bool _failed = false;
  // На широком экране перевод открывается в панели справа, а не в шторке.
  (String, Cue, int, Rect)? _panel;
  final _stackKey = GlobalKey();
  List<QuizSection> _quiz = [];

  // Страница 0 — обложка, дальше текст, в конце — финальный экран.
  int get _count => _pages.length + 2;

  @override
  void initState() {
    super.initState();
    _ctl = PageController(initialPage: _i);
    _load();
    if (!widget.story.mine) {
      loadQuiz(widget.story.asset!).then((q) {
        if (mounted && q.isNotEmpty) setState(() => _quiz = q);
      });
    }
  }

  @override
  void dispose() {
    _ctl.dispose();
    for (final c in _oldCtls) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final text = await storyText(widget.story);
      final dict = await storyDict(widget.story);
      if (!mounted) return;
      setState(() {
        _pages = _paginate(text);
        _dict = dict;
        _i = _i.clamp(0, _count - 1);
      });
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  // Предложения набираем на страницу, пока не наберётся около 550 знаков; абзац
  // при этом можно разрезать, так что страницы получаются ровными.
  static List<List<List<_Token>>> _paginate(String text) {
    final pages = <List<List<_Token>>>[];
    var page = <List<_Token>>[];
    var size = 0;
    for (final p in text.split(RegExp(r'\n\s*\n'))) {
      var para = p.trim();
      final heading = para.startsWith(kHeading);
      if (heading) para = para.substring(kHeading.length).trim();
      if (para.isEmpty) continue;
      // Глава начинается с новой страницы; подряд идущие названия (часть и глава) остаются вместе.
      if (heading && page.any((x) => !x.first.heading)) {
        pages.add(page);
        page = [];
        size = 0;
      }
      var tokens = <_Token>[];
      for (final s in para.split(RegExp(r'(?<=[.!?])\s+'))) {
        if (size > 0 && size + s.length > 560) {
          if (tokens.isNotEmpty) page.add(tokens);
          pages.add(page);
          page = [];
          tokens = [];
          size = 0;
        }
        for (final w in s.split(' ')) {
          tokens.add(_Token(w, s, heading: heading));
        }
        size += s.length + 1;
      }
      if (tokens.isNotEmpty) page.add(tokens);
    }
    if (page.isNotEmpty) pages.add(page);
    return pages;
  }

  bool get _wide => MediaQuery.sizeOf(context).width >= 960;

  void _go(int d) {
    if (_wide) return _turn(d);
    final to = (_i + d).clamp(0, _count - 1);
    if (to == _i) return;
    _ctl.animateToPage(to, duration: Duration(milliseconds: 250), curve: Curves.easeOut);
  }

  void _save() => store.setPosition(widget.story.wordKey, _i == 0 ? null : _i.toDouble());

  // Перелистнуть разворот: d = 1 вперёд, -1 назад.
  void _turn(int d) {
    final to = _i + 2 * d;
    if (to < 0 || to > _count - 1) return;
    setState(() {
      _i = to;
      _panel = null;
    });
    _save();
  }

  void _jump(int page) {
    final to = page.clamp(0, _count - 1);
    if (_wide) {
      setState(() {
        _i = to & ~1;
        _panel = null;
      });
      _save();
    } else if (_ctl.hasClients) {
      _ctl.jumpToPage(to);
    }
  }

  // Названия глав и страницы, с которых они начинаются.
  List<(String, int)> get _toc => [
    for (var i = 0; i < _pages.length; i++)
      for (final para in _pages[i])
        if (para.first.heading) (para.map((t) => t.word).join(' '), i + 1),
  ];

  void _showToc() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: cCard,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.of(ctx).size.height * 0.7),
          child: ListView(
            shrinkWrap: true,
            padding: EdgeInsets.symmetric(vertical: 8),
            children: [
              for (final (title, page) in _toc)
                ListTile(
                  title: Text(
                    store.conv(title),
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: cText),
                  ),
                  trailing: Text(ui('стр. {0}', [page]), style: TextStyle(fontSize: 12, color: cFaint)),
                  onTap: () {
                    Navigator.pop(ctx);
                    _jump(page);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  // Слова из этого рассказа; нажатие переносит на страницу, где слово было сохранено.
  void _showWords() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: cCard,
      isScrollControlled: true,
      builder: (ctx) => ListenableBuilder(
        listenable: store,
        builder: (ctx, _) {
          final list = store.words.where((w) => w.video == widget.story.wordKey).toList().reversed.toList();
          return SafeArea(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: MediaQuery.of(ctx).size.height * 0.7),
              child: list.isEmpty
                  ? Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        ui('Пока нет слов. Нажми на слово в тексте, чтобы добавить его.'),
                        style: TextStyle(fontSize: 14, color: cMuted),
                      ),
                    )
                  : ListView(
                      shrinkWrap: true,
                      padding: EdgeInsets.symmetric(vertical: 8),
                      children: [
                        for (final w in list)
                          ListTile(
                            title: Text(
                              store.conv(w.key),
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: cText),
                            ),
                            subtitle: Text(w.tr, style: TextStyle(fontSize: 14, color: cMuted)),
                            trailing: Text(
                              ui('стр. {0}', [w.t.toInt()]),
                              style: TextStyle(fontSize: 12, color: cFaint),
                            ),
                            onTap: () {
                              Navigator.pop(ctx);
                              final to = w.t.toInt().clamp(0, _count - 1);
                              _jump(to);
                            },
                          ),
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }

  // Одно слово или выделенная фраза (долгое нажатие и движение пальца).
  static const _cardW = 320.0, _cardH = 480.0;

  Size get _area => (_stackKey.currentContext?.size) ?? MediaQuery.sizeOf(context);

  double _cardLeft(Rect at) {
    final w = _area.width;
    final right = at.right + 12;
    final left = right + _cardW <= w - 8 ? right : at.left - 12 - _cardW;
    return left.clamp(8.0, (w - _cardW - 8).clamp(8.0, double.infinity));
  }

  double _cardTop(Rect at) => at.top.clamp(8.0, (_area.height - _cardH - 8).clamp(8.0, double.infinity));

  // Прямоугольник слова из глобальных координат в координаты области книги.
  Rect _toStack(Rect g) {
    final box = _stackKey.currentContext?.findRenderObject();
    if (box is! RenderBox) return g;
    return g.shift(-box.localToGlobal(Offset.zero));
  }

  void _openPhrase(List<_Token> ts, int page, Rect at) {
    // Тире и прочие значки без букв не слова.
    final words = [
      for (final t in ts)
        if (RegExp(r'\p{L}', unicode: true).hasMatch(t.word) || ts.length > 1) t.word,
    ];
    if (words.isEmpty || !RegExp(r'\p{L}', unicode: true).hasMatch(words.join())) return;
    final cue = Cue(page.toDouble(), page.toDouble(), ts.first.sentence);
    if (_wide) {
      final raw = words.join(' ');
      // Повторное нажатие на то же слово закрывает карточку.
      final p = _panel;
      setState(() => _panel = p != null && p.$1 == raw && p.$3 == page ? null : (raw, cue, page, _toStack(at)));
      return;
    }
    showWord(
      context,
      raw: words.join(' '),
      cue: cue,
      dict: _dict,
      videoId: widget.story.wordKey,
      place: ui('стр. {0}', [page]),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Широкий экран: шапка на всю ширину, а книга лежит на белой плашке с тенью на сером фоне.
    final wide = _wide;
    if (_wasWide != wide) {
      if (_wasWide != null && !wide) {
        _oldCtls.add(_ctl);
        _ctl = PageController(initialPage: _i);
      }
      if (wide) _i &= ~1;
      _wasWide = wide;
    }
    if (wide) {
      return Scaffold(
        backgroundColor: cBg,
        body: Focus(
          autofocus: true,
          onKeyEvent: (_, e) {
            if (e is! KeyDownEvent) return KeyEventResult.ignored;
            if (e.logicalKey == LogicalKeyboardKey.arrowRight) {
              _turn(1);
              return KeyEventResult.handled;
            }
            if (e.logicalKey == LogicalKeyboardKey.arrowLeft) {
              _turn(-1);
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ColoredBox(
                  color: cBg,
                  child: SizedBox(
                    height: kTopBarHeight,
                    child: Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: _header()),
                  ),
                ),
                Divider(height: 1, color: cLine),
                Expanded(
                  child: Stack(
                    key: _stackKey,
                    children: [
                      Positioned.fill(child: _bookArea()),
                      if (_panel case (final raw, final cue, final page, final at))
                        Positioned(
                          // Карточка рядом со словом: справа, а если там тесно — слева.
                          left: _cardLeft(at),
                          top: _cardTop(at),
                          width: _cardW,
                          child: PointerInterceptor(
                            child: TapRegion(
                              onTapOutside: (_) => setState(() => _panel = null),
                              child: Material(
                                color: cCard,
                                surfaceTintColor: Colors.transparent,
                                elevation: 8,
                                borderRadius: BorderRadius.circular(8),
                                clipBehavior: Clip.antiAlias,
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(maxHeight: 480),
                                  child: Stack(
                                    children: [
                                      SingleChildScrollView(
                                        child: WordCard(
                                          key: ValueKey('$raw@$page'),
                                          raw: raw,
                                          cue: cue,
                                          dict: _dict,
                                          videoId: widget.story.wordKey,
                                          place: ui('стр. {0}', [page]),
                                          compact: true,
                                          onClose: () => setState(() => _panel = null),
                                        ),
                                      ),
                                      Positioned(
                                        top: 8,
                                        right: 8,
                                        child: IconButton(
                                          icon: Icon(Icons.close, size: 20, color: cMuted),
                                          onPressed: () => setState(() => _panel = null),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return _narrow();
  }

  Widget _bookArea() {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 1280),
        child: Padding(
          padding: EdgeInsets.fromLTRB(24, 32, 24, 24),
          child: Container(
            decoration: BoxDecoration(
              color: cCard,
              borderRadius: BorderRadius.circular(4),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.10), blurRadius: 32, offset: Offset(0, 8))],
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _spread()),
                if (_pages.isNotEmpty) _footer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _narrow() {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 720),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: kTopBarHeight,
                  child: Padding(padding: EdgeInsets.only(left: 12, right: 12), child: _header()),
                ),
                Expanded(child: _body()),
                if (_pages.isNotEmpty) _footer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _header() {
    final s = widget.story;
    return Row(
      children: [
        IconButton(
          tooltip: ui('Назад'),
          icon: Icon(Icons.arrow_back_ios_new, size: 18, color: cText),
          onPressed: () => Navigator.pop(context),
        ),
        Expanded(
          child: Text(
            store.conv(s.title),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: cText),
          ),
        ),
        if (_toc.isNotEmpty)
          IconButton(
            tooltip: ui('Оглавление'),
            icon: Icon(Icons.toc_rounded, size: 24, color: cText),
            onPressed: _showToc,
          ),
        ListenableBuilder(
          listenable: store,
          builder: (context, _) {
            final n = store.wordCount(s.wordKey);
            return IconButton(
              tooltip: ui('Добавленные слова'),
              icon: Badge(
                isLabelVisible: n > 0,
                label: Text('$n'),
                backgroundColor: cViolet,
                child: Icon(Icons.bookmark_border_rounded, size: 24, color: cText),
              ),
              onPressed: _showWords,
            );
          },
        ),
        SettingsButton(title: ui('Настройки книги')),
      ],
    );
  }

  Widget _body() {
    return _failed
        ? Padding(
            padding: EdgeInsets.all(24),
            child: Text(ui('Не удалось открыть рассказ.'), style: TextStyle(fontSize: 14, color: cMuted)),
          )
        : _pages.isEmpty
        ? SizedBox.shrink()
        : ListenableBuilder(
            // Слова, сохранённые прямо сейчас, подчёркиваются сразу.
            listenable: store,
            builder: (context, _) => PageView.builder(
              controller: _ctl,
              itemCount: _count,
              onPageChanged: (i) {
                setState(() => _i = i);
                _save();
              },
              itemBuilder: (_, i) => _pageAt(i),
            ),
          );
  }

  Widget _pageAt(int i) => i == 0
      ? _cover()
      : i == _count - 1
      ? _finish()
      : _text(_pages[i - 1], i, last: i == _count - 2);

  // Поля листа на развороте.
  Widget _paper(int i) => ColoredBox(
    color: cCard,
    child: i < 0 || i >= _count
        ? SizedBox.expand()
        : Padding(padding: EdgeInsets.fromLTRB(20, 32, 20, 0), child: _pageAt(i)),
  );

  // Два листа рядом.
  Widget _spread() {
    if (_failed) return _body();
    if (_pages.isEmpty) return SizedBox.shrink();
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: _paper(_i)),
          Expanded(child: _paper(_i + 1)),
        ],
      ),
    );
  }

  // Без полосы прокрутки: на Android/десктопе/вебе она рисуется поверх текста.
  Widget _noBar(Widget child) =>
      ScrollConfiguration(behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false), child: child);

  Widget _cover() {
    final s = widget.story;
    return LayoutBuilder(
      builder: (context, box) => _noBar(
        SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: ExcludeSemantics(
                    // Обложки бывают и горизонтальными, и вертикальными — показываем целиком.
                    // На развороте обложка ниже трети листа, чтобы страница обошлась без прокрутки.
                    child: _wide && s.landscape
                        ? SizedBox(
                            width: double.infinity,
                            height: box.maxHeight * 0.34,
                            child: storyCoverImage(s),
                          )
                        : _wide
                        ? ConstrainedBox(
                            constraints: BoxConstraints(maxHeight: box.maxHeight * 0.34),
                            child: storyCoverImage(s, fit: BoxFit.contain),
                          )
                        : storyCoverImage(s, fit: BoxFit.fitWidth, width: double.infinity),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                store.conv(s.title),
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: -0.6, color: cText),
              ),
              SizedBox(height: 4),
              Text(s.author, style: TextStyle(fontSize: 14, color: cMuted)),
              if (s.level.isNotEmpty)
                Padding(padding: EdgeInsets.only(top: 6), child: DifficultyLabel(s.level, size: 14)),
              SizedBox(height: 14),
              Text(store.conv(s.blurb), style: TextStyle(fontSize: 16, height: 1.5, color: cText)),
              SizedBox(height: 14),
              Text(
                ui(
                  'Нажимай на слова, чтобы увидеть перевод; удерживай и веди пальцем, чтобы выделить фразу. Листай вправо — рассказ начнётся.',
                ),
                style: TextStyle(fontSize: 13, height: 1.45, color: cFaint),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _text(List<List<_Token>> paragraphs, int page, {bool last = false}) {
    return _noBar(
      SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(_wide ? 16 : 20, 8, _wide ? 16 : 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final para in paragraphs)
              Padding(
                padding: EdgeInsets.only(bottom: 16),
                child: _StoryPara(para, word: _word, onPhrase: (ts, at) => _openPhrase(ts, page, at)),
              ),
            if (last && widget.story.source.isNotEmpty) ...[
              SizedBox(height: 8),
              Text(
                ui('Источник: {0}', [widget.story.source]),
                style: TextStyle(fontSize: 12, height: 1.45, color: cFaint),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // Последняя страница: рассказ прочитан, отсюда можно перейти к заданиям.
  Widget _finish() {
    final s = widget.story;
    return _noBar(
      SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(24, 48, 24, 24),
        child: Column(
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(color: cAccent, shape: BoxShape.circle),
              child: Icon(KIcons.done, size: 44, color: cInk),
            ),
            SizedBox(height: 24),
            Text(
              ui('Рассказ прочитан'),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, letterSpacing: -0.5, color: cText),
            ),
            SizedBox(height: 10),
            Text(
              _quiz.isEmpty
                  ? ui('Вот и конец рассказа «{0}». Возвращайся к нему, чтобы повторить слова.', [store.conv(s.title)])
                  : ui('Вот и конец рассказа «{0}». Проверь, как ты его понял: ответь на вопросы по смыслу и словам.', [
                      store.conv(s.title),
                    ]),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, height: 1.5, color: cMuted),
            ),
            SizedBox(height: 28),
            if (_quiz.isNotEmpty)
              ListenableBuilder(
                listenable: store,
                builder: (context, _) {
                  final left = _quiz.where((q) => store.quizResult(s.asset!, q.title) == null).length;
                  return SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: cViolet,
                        foregroundColor: cOnViolet,
                        minimumSize: Size.fromHeight(52),
                      ),
                      icon: Icon(KIcons.tasks, size: 20),
                      label: Text(
                        left > 0 ? ui('Задания · {0}', [left]) : ui('Задания'),
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          settings: RouteSettings(name: 'SubPage'),
                          builder: (_) => SubPage(
                            title: ui('Задания'),
                            child: QuizList(videoId: s.asset!, sections: _quiz),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            SizedBox(height: 8),
            TextButton(
              onPressed: () => _wide
                  ? _jump(0)
                  : _ctl.animateToPage(0, duration: Duration(milliseconds: 350), curve: Curves.easeOut),
              child: Text(
                ui('Читать сначала'),
                style: TextStyle(fontWeight: FontWeight.w700, color: cMuted),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _word(_Token t, bool selected) {
    final key = toLat(cleanWord(t.word)).toLowerCase();
    final saved = key.isNotEmpty && store.isSaved(key);
    return Text(
      store.conv(t.word),
      style: TextStyle(
        fontSize: (_wide ? 18 : 19) + (t.heading ? 3 : 0),
        fontWeight: t.heading ? FontWeight.w800 : null,
        height: 1.5,
        color: cText,
        // Сохранённые слова подчёркнуты фиолетовым, как в субтитрах.
        decoration: saved ? TextDecoration.underline : null,
        decorationColor: cViolet,
        decorationThickness: 2,
      ),
    );
  }

  Widget _footer() {
    Widget arrow(int d, IconData icon, String label) {
      final step = _wide ? 2 : 1;
      final off = d < 0 ? _i == 0 : _i + step > _count - 1;
      return Opacity(
        opacity: off ? 0.35 : 1,
        child: Pill('', icon: icon, label: label, onTap: () => _go(d)),
      );
    }

    // Доля прочитанного: по последней видимой странице (на развороте — правой).
    final last = _count - 1;
    final seen = (_wide ? _i + 1 : _i).clamp(0, last);
    final progress = last <= 0 ? 0.0 : seen / last;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: progress),
                duration: Duration(milliseconds: 250),
                curve: Curves.easeOut,
                builder: (_, v, _) => LinearProgressIndicator(
                  value: v,
                  minHeight: 5,
                  backgroundColor: cLine,
                  valueColor: AlwaysStoppedAnimation(cViolet),
                ),
              ),
            ),
          ),
          Row(
            children: [
              arrow(-1, KIcons.arrowLeft, ui('Предыдущая страница')),
              Expanded(
                child: Center(
                  child: Text(
                    _i == 0
                        ? ui('Начало')
                        : _i == _count - 1
                        ? ui('Конец')
                        : _wide
                        ? '$_i–${(_i + 1).clamp(0, _count - 2)} из ${_count - 2}'
                        : '$_i из ${_count - 2}',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: cFaint),
                  ),
                ),
              ),
              arrow(1, KIcons.arrowRight, ui('Следующая страница')),
            ],
          ),
        ],
      ),
    );
  }
}

/// Абзац: нажатие на слово открывает его карточку, долгое нажатие и движение пальца выделяют фразу.
class _StoryPara extends StatefulWidget {
  const _StoryPara(this.tokens, {required this.word, required this.onPhrase});
  final List<_Token> tokens;
  final Widget Function(_Token, bool selected) word;
  final void Function(List<_Token>, Rect) onPhrase;

  @override
  State<_StoryPara> createState() => _StoryParaState();
}

class _StoryParaState extends State<_StoryPara> {
  static const _gap = 6.0;
  int? _from, _to;
  List<GlobalKey> _keys = [];
  // Мышь выделяет сразу при нажатии и движении, как обычный текст; палец — долгим нажатием.
  bool _mouse = false;

  void _down(PointerDownEvent e) {
    _mouse = e.kind == PointerDeviceKind.mouse;
    if (!_mouse) return;
    final i = _wordAt(e.position);
    setState(() => _from = _to = i);
  }

  void _move(PointerMoveEvent e) {
    if (!_mouse || _from == null) return;
    final j = _wordAt(e.position);
    if (j != null && j != _to) setState(() => _to = j);
  }

  void _up(PointerUpEvent e) {
    if (!_mouse) return;
    _finish();
  }

  // Слово под пальцем; между словами берём ближайшее.
  int? _wordAt(Offset global) {
    int? best;
    var bestD = double.infinity;
    for (var i = 0; i < _keys.length; i++) {
      final box = _keys[i].currentContext?.findRenderObject();
      if (box is! RenderBox || !box.attached) continue;
      final r = box.localToGlobal(Offset.zero) & box.size;
      final d = r.inflate(_gap).contains(global) ? 0.0 : (r.center - global).distance;
      if (d < bestD) {
        bestD = d;
        best = i;
      }
    }
    return best;
  }

  void _finish() {
    final a = _from, b = _to;
    setState(() => _from = _to = null);
    if (a == null || b == null) return;
    final lo = a < b ? a : b, hi = a < b ? b : a;
    widget.onPhrase(widget.tokens.sublist(lo, hi + 1), _rectOf(lo, hi));
  }

  // Рамка выделенных слов в глобальных координатах.
  Rect _rectOf(int lo, int hi) {
    Rect? r;
    for (var i = lo; i <= hi; i++) {
      final box = _keys[i].currentContext?.findRenderObject();
      if (box is! RenderBox || !box.attached) continue;
      final w = box.localToGlobal(Offset.zero) & box.size;
      r = r == null ? w : r.expandToInclude(w);
    }
    return r ?? Rect.zero;
  }

  @override
  Widget build(BuildContext context) {
    final ts = widget.tokens;
    if (_keys.length != ts.length) _keys = List.generate(ts.length, (_) => GlobalKey());
    final a = _from, b = _to;
    final lo = a == null || b == null ? -1 : (a < b ? a : b);
    final hi = a == null || b == null ? -1 : (a < b ? b : a);
    return MouseRegion(
      cursor: SystemMouseCursors.text,
      child: Listener(
        onPointerDown: _down,
        onPointerMove: _move,
        onPointerUp: _up,
        onPointerCancel: (_) => setState(() => _from = _to = null),
        child: Wrap(
          children: [
            for (var i = 0; i < ts.length; i++)
              GestureDetector(
                key: _keys[i],
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (!_mouse) widget.onPhrase([ts[i]], _rectOf(i, i));
                },
                onLongPressStart: (_) => setState(() => _from = _to = i),
                onLongPressMoveUpdate: (d) {
                  final j = _wordAt(d.globalPosition);
                  if (j != null && j != _to) setState(() => _to = j);
                },
                onLongPressEnd: (_) => _finish(),
                // Мышь выделяет через Listener; её движение отменяет долгое нажатие, но выделение сбрасывать нельзя.
                onLongPressCancel: () {
                  if (!_mouse) setState(() => _from = _to = null);
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: i >= lo && i <= hi ? cViolet.withValues(alpha: 0.3) : null,
                    borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(i == lo ? 6 : 0),
                      right: Radius.circular(i == hi ? 6 : 0),
                    ),
                  ),
                  // Отступ справа внутри слова, чтобы пробел между выделенными словами тоже закрашивался.
                  padding: EdgeInsets.only(top: 2, bottom: 2, right: _gap),
                  child: widget.word(ts[i], i >= lo && i <= hi),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Звёздочка рассказа; на вертикальной карточке лежит поверх обложки.
class _StoryStar extends StatelessWidget {
  const _StoryStar(this.story, {required this.onCover});
  final Story story;
  final bool onCover;

  @override
  Widget build(BuildContext context) {
    if (!onCover) return LikeButton(story.wordKey);
    return StarOnCover(story.wordKey);
  }
}
