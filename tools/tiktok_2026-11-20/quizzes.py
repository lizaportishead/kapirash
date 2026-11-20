Q = {}
def M(qr, qe, o, a, quote, er, ee): return (qr, qe, o[0], o[1], a, quote, er, ee)
def Lq(q, o, a, er, ee): return (q, o[0], o[1], a, er, ee)

# Željko — opšta kultura
Q['7707293511497927944'] = {
'M': [
 M("О какой столице спрашивает мама первым делом?", "Which capital does the mother ask about first?", (["Бразилии","Франции","Италии","Японии"], ["Brazil","France","Italy","Japan"]), 0, "koji je glavni grad Brazila", "какая столица Бразилии.", "what is the capital of Brazil."),
 M("Что сын отвечает про Первую мировую войну?", "What does the son answer about the First World War?", (["с 1914 по 1980","с 1939 по 1945","с 1900 по 1910","не отвечает"], ["from 1914 to 1980","from 1939 to 1945","from 1900 to 1910","he does not answer"]), 0, "Od 1914 do 1980", "с 1914 по 1980 (неверно).", "from 1914 to 1980 (wrong)."),
 M("Как сын определяет экватор?", "How does the son define the equator?", (["воображаемая линия, делящая землю","река в Африке","высокая гора","океанское течение"], ["an imaginary line dividing the earth","a river in Africa","a high mountain","an ocean current"]), 0, "Zamišljena linija koja deli zemlju na dva dela", "воображаемая линия, которая делит землю на две части.", "an imaginary line that divides the earth into two parts."),
 M("Зачем, по мнению мамы, нужны знания?", "Why does the mother think knowledge matters?", (["чтобы не опозориться на свидании","чтобы сдать экзамен","чтобы найти работу","чтобы стать учителем"], ["so as not to embarrass himself on a date","to pass an exam","to find a job","to become a teacher"]), 0, "nećeš da znaš, obrukaćeš se", "не будешь знать, опозоришься.", "you will not know, you will embarrass yourself."),
],
'L': [
 Lq("A šta je *ekvator*?", (["экватор","полюс","океан","материк"], ["equator","pole","ocean","continent"]), 0, "Ekvator — экватор.", "Ekvator — the equator."),
 Lq("Ne interesuje me, *gledam* nešto.", (["смотрю","читаю","ем","слушаю"], ["I watch","I read","I eat","I listen"]), 0, "Gledati — смотреть.", "Gledati — to watch."),
 Lq("Ajde bre, pa kako te *smaram*?", (["достаю","люблю","учу","слышу"], ["I annoy","I love","I teach","I hear"]), 0, "Smarati — доставать, надоедать.", "Smarati — to annoy."),
 Lq("A ako sutra ideš sa devojkom na *dejt*,", (["свидание","работу","море","концерт"], ["date","job","seaside","concert"]), 0, "Dejt — свидание (от англ. date).", "Dejt — a date (from English)."),
],
'G': [
 ("Željko, koji je glavni grad ___?", ["Brazila","Brazil","Brazilu","Brazilom"], 0, "Родительный: glavni grad чего? — Brazila.", "Genitive: the capital of what? — Brazila."),
 ("A kada je bio ___ svetski rat?", ["Prvi","Prva","Prvo","Prvog"], 0, "Согласуется с rat (м. р.): Prvi svetski rat.", "Agrees with rat (masc.): Prvi svetski rat."),
 ("Zamišljena linija koja deli zemlju na dva ___.", ["dela","deo","delu","delom"], 0, "После dva — родительный ед. ч.: dva dela.", "After dva — genitive singular: dva dela."),
 ("Valjda moraš da znaš ___ kulturu, bre, dete.", ["opštu","opšta","opšte","opštoj"], 0, "Винительный ж. р.: opštu kulturu.", "Accusative feminine: opštu kulturu."),
],
}

# Željko — pregled i večera
Q['7706583468553096456'] = {
'M': [
 M("О чём первый герой спрашивает друга?", "What does the first man ask his friend?", (["свободен ли он завтра","есть ли у него машина","когда он уезжает","сколько стоит дом"], ["whether he is free tomorrow","whether he has a car","when he is leaving","how much a house costs"]), 0, "jesi slobodan sutra pre podne", "ты свободен завтра до обеда.", "are you free tomorrow morning."),
 M("Куда, по словам друга, он едет завтра?", "Where does the friend say he is going tomorrow?", (["в Белград на осмотр","на море","в Нови-Сад","в Ниш"], ["to Belgrade for a check-up","to the seaside","to Novi Sad","to Niš"]), 0, "idem do BG na neki pregled sutra", "я завтра еду в Белград на осмотр.", "I am going to Belgrade for a check-up tomorrow."),
 M("Почему первый хотел пригласить друга на ужин?", "Why did the first man want to invite his friend to dinner?", (["он купил машину","у него день рождения","он получил работу","он женился"], ["he bought a car","it is his birthday","he got a job","he got married"]), 0, "zato što sam kupio auto", "потому что я купил машину.", "because I bought a car."),
 M("Что на самом деле нужно первому?", "What does the first man really need?", (["перетаскать дрова","покрасить забор","починить машину","помочь с переездом"], ["to have his firewood moved","to paint a fence","to fix a car","help moving house"]), 0, "treba da mi prebaciš drva", "ты должен перетаскать мне дрова.", "you have to move my firewood."),
],
'L': [
 Lq("Ej, jesi *slobodan* sutra pre podne?", (["свободен","занят","болен","готов"], ["free","busy","ill","ready"]), 0, "Slobodan — свободный.", "Slobodan — free."),
 Lq("Aaa, mogu ja sutra uveče, mogu, *otkazaću* ja pregled.", (["отменю","сделаю","куплю","перенесу"], ["I will cancel","I will do","I will buy","I will move"]), 0, "Otkazati — отменить.", "Otkazati — to cancel."),
 Lq("Tačno sam znao da *lažeš* i da ne ideš u BG.", (["врёшь","спишь","бежишь","плачешь"], ["you lie","you sleep","you run","you cry"]), 0, "Lagati — врать.", "Lagati — to lie."),
 Lq("E pa ne idemo na večeru, nego treba da mi prebaciš *drva*.", (["дрова","воду","камни","мебель"], ["firewood","water","stones","furniture"]), 0, "Drva — дрова.", "Drva — firewood."),
],
'G': [
 ("Ej, jesi slobodan sutra pre ___?", ["podne","podneva","podnevu","podnem"], 0, "Устойчивое выражение: pre podne — до полудня.", "Fixed phrase: pre podne — before noon."),
 ("Eee, pa idem do BG na neki ___ sutra, što?", ["pregled","pregleda","pregledu","pregledom"], 0, "Куда? на что? — винительный: na pregled.", "Where to? — accusative: na pregled."),
 ("E, stvarno šteta, hteo sam da te ___ večerom zato što sam kupio auto.", ["častim","častio","časti","častiš"], 0, "Da + настоящее, 1 л.: da te častim.", "Da + present, 1st person: da te častim."),
 ("Sad ne možeš da mi kažeš ne, znam da ne ___ ništa.", ["radiš","radi","radim","rade"], 0, "2 л. ед. ч.: ti radiš.", "2nd person singular: ti radiš."),
],
}

# Gagi — blind date
Q['7705138725679926549'] = {
'M': [
 M("Какого роста парня хочет девушка?", "How tall a guy does the girl want?", (["170","180","190","200"], ["170","180","190","200"]), 2, "Koliko visok? 190", "насколько высокий? 190.", "how tall? 190."),
 M("Что девушка называет «опасным»?", "What does the girl mean by \"dangerous\"?", (["быть главным в городе","иметь машину","драться","носить чёрное"], ["being the boss in town","having a car","fighting","wearing black"]), 0, "Da bude glavni u gradu", "чтобы был главным в городе.", "that he is the boss in town."),
 M("Какой «красный флаг» в парне называет девушка?", "What red flag in a boyfriend does the girl name?", (["слишком ревнивый","слишком высокий","слишком тихий","слишком богатый"], ["too jealous","too tall","too quiet","too rich"]), 0, "Da je previše ljubomoran", "чтобы он был слишком ревнивым.", "that he is too jealous."),
 M("Какой «красный флаг» в девушке называет парень?", "What red flag in a girlfriend does the guy name?", (["часто гуляет с лучшим другом","много тратит","поздно встаёт","не готовит"], ["goes out a lot with her best friend","spends a lot","gets up late","does not cook"]), 0, "Da previše izlazi sa najboljim drugom", "чтобы она слишком часто гуляла с лучшим другом.", "that she goes out too much with her best friend."),
],
'L': [
 Lq("Koji je tvoj *tip* momka?", (["тип","цвет","возраст","город"], ["type","colour","age","city"]), 0, "Tip — тип.", "Tip — type."),
 Lq("Da je onako *niža* od mene, da je plavuša.", (["ниже","выше","старше","умнее"], ["shorter","taller","older","smarter"]), 0, "Niža — ниже (ж. р.).", "Niža — shorter (fem.)."),
 Lq("Pa mogu da budem *glavni*.", (["главным","добрым","высоким","смелым"], ["the boss","kind","tall","brave"]), 0, "Glavni — главный.", "Glavni — main, the boss."),
 Lq("Da previše *izlazi* sa najboljim drugom.", (["гуляет","ссорится","работает","живёт"], ["goes out","quarrels","works","lives"]), 0, "Izlaziti — выходить, гулять.", "Izlaziti — to go out."),
],
'G': [
 ("Da li si ti ___, dečko?", ["opasan","opasna","opasno","opasni"], 0, "Согласуется с ti (м. р.): opasan.", "Agrees with ti (masc.): opasan."),
 ("Šta ti voliš kod ___?", ["devojaka","devojke","devojkama","devojku"], 0, "Kod + родительный мн. ч.: kod devojaka.", "Kod + genitive plural: kod devojaka."),
 ("Da previše izlazi sa najboljim ___.", ["drugom","drug","druga","drugu"], 0, "Sa + творительный: sa drugom.", "Sa + instrumental: sa drugom."),
 ("Da li imaš najboljeg ___?", ["druga","drug","drugu","drugom"], 0, "Imati + винительный (одуш.): najboljeg druga.", "Imati + accusative (animate): najboljeg druga."),
],
}

# Gagi — test prijateljstva
Q['7703247076628434228'] = {
'M': [
 M("Сколько лет девушки дружат?", "How many years have the girls been friends?", (["1","2","5","10"], ["1","2","5","10"]), 1, "Koliko dugo se družite? Dve godine", "как давно вы дружите? Два года.", "how long have you been friends? Two years."),
 M("Какую тайну рассказала первая девушка?", "What secret did the first girl tell?", (["соврала, что спит, и пошла с другой подругой","разбила телефон","списала на экзамене","потеряла деньги"], ["she lied that she was asleep and went out with another friend","she broke a phone","she cheated on an exam","she lost money"]), 0, "ja sam slagala da spavam", "я соврала, что сплю.", "I lied that I was asleep."),
 M("О чём не рассказала вторая девушка?", "What had the second girl not told?", (["что Марко изменил подруге","что переезжает","что получила двойку","что влюбилась"], ["that Marko cheated on her friend","that she is moving","that she got a bad grade","that she fell in love"]), 0, "tebe je Marko prevario pre možda deset dana", "Марко тебе изменил, наверное, десять дней назад.", "Marko cheated on you maybe ten days ago."),
 M("С кем Марко изменил?", "Who did Marko cheat with?", (["с Леной","с Марией","с Аникой","с Миликой"], ["with Lena","with Marija","with Anika","with Milica"]), 0, "Sa Lenom", "с Леной.", "with Lena."),
],
'L': [
 Lq("Reci mi *tajnu* koju nikad nisi rekla svojoj drugarici.", (["тайну","правду","песню","шутку"], ["secret","truth","song","joke"]), 0, "Tajna — тайна.", "Tajna — a secret."),
 Lq("A kada ste *raskinuli*?", (["расстались","поженились","поссорились","познакомились"], ["broke up","got married","quarrelled","met"]), 0, "Raskinuti — расстаться.", "Raskinuti — to break up."),
 Lq("Pa rekao mi je da nikome ne *govorim*.", (["говорю","пишу","звоню","показываю"], ["I tell","I write","I call","I show"]), 0, "Govoriti — говорить.", "Govoriti — to speak, tell."),
 Lq("Ali ti si moja drugarica, ne treba da mi *kriješ*.", (["скрываешь","даришь","даёшь","просишь"], ["you hide","you give","you hand","you ask"]), 0, "Kriti — скрывать.", "Kriti — to hide."),
],
'G': [
 ("Koliko dugo se ___?", ["družite","družim","druži","družili"], 0, "2 л. мн. ч.: vi se družite.", "2nd person plural: vi se družite."),
 ("Pre pet ___.", ["dana","dan","danu","dani"], 0, "После пет — родительный мн. ч.: pet dana.", "After pet — genitive plural: pet dana."),
 ("A s kim me je prevario? Sa ___.", ["Lenom","Lena","Lenu","Lene"], 0, "Sa + творительный: sa Lenom.", "Sa + instrumental: sa Lenom."),
 ("Jesi dalje sa ___?", ["Markom","Marko","Marka","Marku"], 0, "Sa + творительный: sa Markom.", "Sa + instrumental: sa Markom."),
],
}

# Luka — srpske reči
Q['7688394405631380756'] = {
'M': [
 M("Кто угадывает сербские слова?", "Who guesses Serbian words?", (["кореец","японец","турок","немец"], ["a Korean","a Japanese","a Turk","a German"]), 0, "Korejac pogađa srpske reči", "кореец угадывает сербские слова.", "a Korean guesses Serbian words."),
 M("Что значит «džabalebaroš»?", "What does \"džabalebaroš\" mean?", (["бездельник, сидящий по кафе","учитель","повар","водитель"], ["an idler sitting in cafés","a teacher","a cook","a driver"]), 0, "neko ko tipa po ceo dan sedi po kafićima i ne radi ništa", "тот, кто целый день сидит по кафе и ничего не делает.", "someone who sits in cafés all day and does nothing."),
 M("Почему герой закрыл окна?", "Why did the man close the windows?", (["ему сказали, что сквозняк","шёл дождь","было шумно","стало жарко"], ["he was told there was a draught","it was raining","it was noisy","it was hot"]), 0, "i onda kaže, jao, promaja", "а она говорит: ой, сквозняк.", "and then she says, oh, a draught."),
 M("Что значит слово «šalabajzer»?", "What does the word \"šalabajzer\" mean?", (["ненадёжный человек","хороший друг","учитель","сосед"], ["an unreliable person","a good friend","a teacher","a neighbour"]), 0, "To je kao neka nepouzdana osoba", "это что-то вроде ненадёжного человека.", "it is like an unreliable person."),
],
'L': [
 Lq("Džabalebaroš znači neko ko tipa po ceo dan sedi po *kafićima* i ne radi ništa.", (["кафе","школам","улицам","домам"], ["cafés","schools","streets","houses"]), 0, "Kafić — кафе.", "Kafić — a café."),
 Lq("To je kao neka *nepouzdana* osoba, ne možeš da mu veruješ.", (["ненадёжная","умная","красивая","старая"], ["unreliable","clever","beautiful","old"]), 0, "Nepouzdan — ненадёжный.", "Nepouzdan — unreliable."),
 Lq("Neki bi mi rekli da sam *korenski* udbaš.", (["стопроцентный","бывший","молодой","одинокий"], ["through and through","former","young","lonely"]), 0, "Korenski — коренной, до мозга костей.", "Korenski — to the core."),
 Lq("Znaš, hteo sam da otvorim *prozore* i onda kaže, jao, promaja.", (["окна","двери","шкафы","коробки"], ["windows","doors","wardrobes","boxes"]), 0, "Prozor — окно.", "Prozor — window."),
],
'G': [
 ("Džabalebaroš znači neko ko tipa po ceo ___ sedi po kafićima i ne radi ništa.", ["dan","dana","danu","danom"], 0, "Po ceo dan — весь день (винительный).", "Po ceo dan — all day (accusative)."),
 ("Znaš, hteo sam da otvorim ___ i onda kaže, jao, promaja.", ["prozore","prozora","prozorom","prozoru"], 0, "Винительный мн. ч.: otvoriti prozore.", "Accusative plural: otvoriti prozore."),
 ("I onda sam morao da ___ prozore.", ["zatvorim","zatvorio","zatvaranje","zatvori"], 0, "Morati da + настоящее: da zatvorim.", "Morati da + present: da zatvorim."),
 ("Neki bi mi rekli da ___ korenski udbaš.", ["sam","je","si","smo"], 0, "Da sam — «что я».", "Da sam — \"that I am\"."),
],
}

# Luka — gorivo 200 evra
Q['7671954464168938773'] = {
'M': [
 M("Что получит первый, кто остановится и поможет?", "What does the first person who stops and helps get?", (["200 евро","100 евро","машину","телефон"], ["200 euros","100 euros","a car","a phone"]), 0, "osvaja 200 evra", "выигрывает 200 евро.", "wins 200 euros."),
 M("Что у героя в руках?", "What does the man have with him?", (["канистра","зонт","чемодан","цветы"], ["a canister","an umbrella","a suitcase","flowers"]), 0, "a ja sam sa kanisterom čekao", "а я с канистрой ждал.", "and I waited with a canister."),
 M("Что ему нужно?", "What does he need?", (["немного дизеля","шины","вода","бензин"], ["a little diesel","tyres","water","petrol"]), 0, "treba mi malo dizela", "мне нужно немного дизеля.", "I need a little diesel."),
 M("Что герой говорит в конце о людях?", "What does he say about people at the end?", (["надо быть людьми","не стоило","всё ложь","он спешит"], ["we should be decent people","it was not necessary","everything is a lie","he is in a hurry"]), 0, "Treba da budemo ljudi", "надо быть людьми.", "we should be decent people."),
],
'L': [
 Lq("Prolazilo je dosta *automobila*", (["машин","людей","лодок","птиц"], ["cars","people","boats","birds"]), 0, "Automobil — автомобиль; dosta automobila — много машин.", "Automobil — a car; dosta automobila — many cars."),
 Lq("Uglavnom, niko nije ni *obraćao* pažnju na mene.", (["обращал","терял","брал","искал"], ["paid","lost","took","looked for"]), 0, "Obraćati pažnju — обращать внимание.", "Obraćati pažnju — to pay attention."),
 Lq("Mnogo vam hvala što ste *stali*.", (["остановились","ушли","упали","уехали"], ["stopped","left","fell","drove off"]), 0, "Stati — остановиться.", "Stati — to stop."),
 Lq("Mogu da vas *počastim* što ste stali?", (["угощу","спрошу","обману","отвезу"], ["treat","ask","deceive","drive"]), 0, "Počastiti — угостить.", "Počastiti — to treat."),
],
'G': [
 ("Prva osoba koja stane i pomogne ___, sipa gorivo", ["mi","me","ja","meni"], 0, "Pomoći + дательный (энклитика): mi.", "Pomoći + dative (clitic): mi."),
 ("Prolazilo je dosta automobila, a ja sam sa ___ čekao", ["kanisterom","kanister","kanistera","kanisteru"], 0, "Sa + творительный: sa kanisterom.", "Sa + instrumental: sa kanisterom."),
 ("200 evra za ___.", ["vas","vi","vama","vaš"], 0, "Za + винительный: za vas.", "Za + accusative: za vas."),
 ("Niko nije ___ da stane.", ["hteo","hteti","hoće","hotela"], 0, "Прош. вр. м. р.: nije hteo.", "Past masc.: nije hteo."),
],
}

# BalkanBet — poslovice
Q['7699461610963750164'] = {
'M': [
 M("Как начинается первая пословица в ролике?", "How does the first proverb in the video start?", (["лучше воробей в руке, чем...","не рой другому яму","семь раз отмерь","что посеешь..."], ["better a sparrow in the hand than...","do not dig a pit for another","measure seven times","as you sow..."]), 0, "Bolje vrabac u ruci nego", "лучше воробей в руке, чем...", "better a sparrow in the hand than..."),
 M("Чем заканчивается пословица «Dva puta meri»?", "How does the proverb \"Dva puta meri\" end?", (["один раз режь","три раза режь","не режь","режь дважды"], ["cut once","cut three times","do not cut","cut twice"]), 0, "Dva puta meri? Jednom seci", "два раза отмерь? Один раз режь.", "measure twice? Cut once."),
 M("Что, по пословице, лучше, чем лечить?", "What is better than curing, according to the proverb?", (["предотвратить","подождать","забыть","спрятать"], ["preventing","waiting","forgetting","hiding"]), 0, "Bolje sprečiti nego? Lečiti", "лучше предотвратить, чем? Лечить.", "better to prevent than? To cure."),
 M("Кто научил парня пословицам?", "Who taught the guy proverbs?", (["бабушка и дедушка","учитель","мама","друзья"], ["grandma and grandpa","a teacher","mum","friends"]), 0, "Pa, baba i deda", "ну, бабушка и дедушка.", "well, grandma and grandpa."),
],
'L': [
 Lq("*Dobar* glas se daleko čuje.", (["хороший","громкий","тихий","старый"], ["good","loud","quiet","old"]), 0, "Dobar — хороший; dobar glas — добрая слава.", "Dobar — good; dobar glas — a good name."),
 Lq("A ko te *uči* sada?", (["учит","ищет","зовёт","любит"], ["teaches","looks for","calls","loves"]), 0, "Učiti — учить.", "Učiti — to teach."),
 Lq("Dobro, nisi bio *loš*.", (["плох","стар","глуп","тих"], ["bad","old","stupid","quiet"]), 0, "Loš — плохой.", "Loš — bad."),
 Lq("Znači nastavljaš mi ove *poslovice*, da vidimo da li ih sve znaš.", (["пословицы","песни","стихи","анекдоты"], ["proverbs","songs","poems","jokes"]), 0, "Poslovica — пословица.", "Poslovica — a proverb."),
],
'G': [
 ("Dobar glas se ___ čuje.", ["daleko","dalek","daleka","daleke"], 0, "Наречие: daleko — далеко.", "Adverb: daleko — far."),
 ("Dva puta ___? Jednom seci.", ["meri","merim","mera","merenje"], 0, "Повелительное: meri — отмерь.", "Imperative: meri — measure."),
 ("Pa, baba i ___.", ["deda","dede","dedi","dedu"], 0, "Именительный: baba i deda.", "Nominative: baba i deda."),
 ("Nisi pogodio sve da ___ nagradu, ali nisi bio loš.", ["osvojiš","osvojio","osvojiti","osvojim"], 0, "Da + настоящее, 2 л.: da osvojiš.", "Da + present, 2nd person: da osvojiš."),
],
}

# BalkanBet — matematika
Q['7700948073463401749'] = {
'M': [
 M("Что нужно вычислить?", "What has to be calculated?", (["30 разделить на половину и прибавить 10","30 умножить на 2","30 минус 10","половину от 30"], ["divide 30 by a half and add 10","30 times 2","30 minus 10","half of 30"]), 0, "Ako 30 podeliš sa pola i dodaš 10", "если 30 разделить на половину и прибавить 10.", "if you divide 30 by a half and add 10."),
 M("Какой правильный ответ?", "What is the correct answer?", (["70","25","15","40"], ["70","25","15","40"]), 0, "Ako 30 podeliš sa pola i dodaš 10, koliko je to? 70", "если 30 разделить на половину и прибавить 10, сколько получится? 70.", "if you divide 30 by a half and add 10, how much is that? 70."),
 M("Какие неверные ответы называют первыми?", "Which wrong answers are given first?", (["15 и 25","100 и 200","0 и 1","50 и 60"], ["15 and 25","100 and 200","0 and 1","50 and 60"]), 0, "15. 25.", "15, 25.", "15, 25."),
 M("Что просит уточнить второй участник?", "What does the second participant ask to clarify?", (["половина чего","сколько времени","чей вопрос","где ответ"], ["half of what","how much time","whose question","where the answer is"]), 0, "Pola čega, moraš mi razjasniti", "половина чего, ты должен мне объяснить.", "half of what, you have to clarify for me."),
],
'L': [
 Lq("Pet *sekundi*.", (["секунд","минут","часов","дней"], ["seconds","minutes","hours","days"]), 0, "Sekunda — секунда; pet sekundi — пять секунд.", "Sekunda — second; pet sekundi — five seconds."),
 Lq("Okej, bravo, bravo, *doktore*.", (["доктор","друг","учитель","шеф"], ["doctor","friend","teacher","boss"]), 0, "Doktore — звательный п. от doktor.", "Doktore — vocative of doktor."),
 Lq("Lepo je *znao*, bravo.", (["знал","видел","ждал","сказал"], ["knew","saw","waited","said"]), 0, "Znati — знать.", "Znati — to know."),
 Lq("Da, brate, ali mislio sam da me *zafrkavaš*.", (["разыгрываешь","любишь","учишь","слушаешь"], ["you tease","you love","you teach","you listen to"]), 0, "Zafrkavati — дразнить, разыгрывать.", "Zafrkavati — to tease."),
],
'G': [
 ("Ako 30 ___ sa pola i dodaš 10, koliko je to?", ["podeliš","podelim","podeli","podeliti"], 0, "2 л. ед. ч.: ti podeliš.", "2nd person singular: ti podeliš."),
 ("Pola čega, moraš mi ___.", ["razjasniti","razjasnim","razjasnio","razjasni"], 0, "Moraš + инфинитив: razjasniti.", "Moraš + infinitive: razjasniti."),
 ("Uzmi da ti ___.", ["kažem","kažeš","kaže","kazati"], 0, "Da + настоящее, 1 л.: da ti kažem.", "Da + present, 1st person: da ti kažem."),
 ("Lepo je ___, bravo.", ["znao","znala","znalo","znati"], 0, "Прош. вр. м. р.: je znao.", "Past masc.: je znao."),
],
}

# Aveilora — trač parti
Q['7705860963009973511'] = {
'M': [
 M("Куда героиня повела подругу?", "Where did the girl take her friend?", (["на ужин с любимой едой подруги","в кино","в театр","в парк"], ["to a dinner with her friend's favourite food","to the cinema","to the theatre","to the park"]), 0, "ja sam je izvela na večeru i to na njenu omiljenu hranu", "я вывела её на ужин, причём на её любимую еду.", "I took her out to dinner, to her favourite food."),
 M("О ком в основном сплетни?", "Who is the gossip mostly about?", (["о парнях","об учителях","о соседях","о блогерах"], ["about guys","about teachers","about neighbours","about bloggers"]), 0, "to se uglavnom odnosi na momke", "это в основном про парней.", "it is mostly about guys."),
 M("Что такое саке?", "What is sake?", (["японская ракия","вино","чай","пиво"], ["Japanese rakija","wine","tea","beer"]), 0, "to je japanska rakija", "это японская ракия.", "it is Japanese rakija."),
 M("Чем заканчивается сплетничающая вечеринка?", "How does the gossip party end?", (["фотографированием","танцами","сном","спором"], ["taking photos","dancing","sleep","an argument"]), 0, "a to je slikanje", "а это — фотографирование.", "and that is taking photos."),
],
'L': [
 Lq("Moram da kažem da su ove šrimp kuglice bile *preukusne*", (["очень вкусные","холодные","острые","дорогие"], ["delicious","cold","spicy","expensive"]), 0, "Preukusan — очень вкусный.", "Preukusan — delicious."),
 Lq("Nije me zaustavljalo ni to što ne znam da koristim *štapiće*", (["палочки","вилку","ложку","нож"], ["chopsticks","fork","spoon","knife"]), 0, "Štapić — палочка.", "Štapić — a stick, chopstick."),
 Lq("I nakon što smo se najele i *ispričale* sve što nam se desilo minimum pet puta", (["рассказали","забыли","съели","потеряли"], ["told","forgot","ate","lost"]), 0, "Ispričati — рассказать.", "Ispričati — to tell."),
 Lq("I danas idete na jedan *trač* parti sa nama", (["сплетни","чай","танец","спорт"], ["gossip","tea","dance","sports"]), 0, "Trač — сплетни.", "Trač — gossip."),
],
'G': [
 ("I danas idete na jedan trač parti ___ nama", ["sa","za","kod","bez"], 0, "Sa + творительный: sa nama — с нами.", "Sa + instrumental: sa nama — with us."),
 ("A pošto momci nisu dobri, ja sam je izvela na ___ i to na njenu omiljenu hranu.", ["večeru","večera","večere","večeri"], 0, "Куда? — винительный: na večeru.", "Where to? — accusative: na večeru."),
 ("i to na ___ omiljenu hranu", ["njenu","njena","njene","njoj"], 0, "Винительный ж. р.: njenu hranu.", "Accusative feminine: njenu hranu."),
 ("postoji samo jedan način da se ___ trač partija", ["završi","završio","završiti","završen"], 0, "Da + настоящее, 3 л.: da se završi.", "Da + present, 3rd person: da se završi."),
],
}

# Aveilora — karta za Pitbulla
Q['7707684273792240904'] = {
'M': [
 M("Когда она купила билет?", "When did she buy the ticket?", (["за три часа до начала","за неделю","вчера","месяц назад"], ["three hours before the start","a week ago","yesterday","a month ago"]), 0, "tri sata pre nego što koncert treba da počne", "за три часа до начала концерта.", "three hours before the concert starts."),
 M("О чём она жалеет?", "What does she regret?", (["что не будет лысой","что опоздала","что билет дорогой","что не взяла друга"], ["that she will not be bald","that she is late","that the ticket is expensive","that she did not take a friend"]), 0, "jedino što mi je žao je što neće biti ćelava", "единственное, о чём я жалею, — что не буду лысой.", "the only thing I regret is that I will not be bald."),
 M("Почему ей «так и надо»?", "Why does it \"serve her right\"?", (["всё делает в последний момент","потеряла деньги","не слушала друзей","не выспалась"], ["she does everything at the last moment","she lost money","she did not listen to friends","she did not sleep"]), 0, "kada sve radim u posljednjem trenutku", "раз я всё делаю в последний момент.", "when I do everything at the last moment."),
 M("Чего она ждёт?", "What is she looking forward to?", (["увидеть всех лысых","поесть","уехать","выспаться"], ["seeing all the bald ones","eating","leaving","sleeping"]), 0, "jedva čekam da vidim sve ćelave", "жду не дождусь, когда увижу всех лысых.", "I cannot wait to see all the bald ones."),
],
'L': [
 Lq("Ja sam *kartu* za Pitbullov koncert kupila sada", (["билет","машину","шапку","куртку"], ["ticket","car","hat","jacket"]), 0, "Karta — билет.", "Karta — a ticket."),
 Lq("i *jedino* što mi je žao je što neće biti ćelava", (["единственное","главное","последнее","первое"], ["the only thing","the main thing","the last thing","the first thing"]), 0, "Jedino — единственное.", "Jedino — the only thing."),
 Lq("Tako mi i treba kada sve radim u posljednjem *trenutku*", (["моменте","городе","году","доме"], ["moment","city","year","house"]), 0, "Trenutak — момент.", "Trenutak — a moment."),
 Lq("i nadam se da ćete mi *oprostiti*", (["простить","забыть","подарить","купить"], ["forgive","forget","give","buy"]), 0, "Oprostiti — простить.", "Oprostiti — to forgive."),
],
'G': [
 ("Ja sam kartu za Pitbullov ___ kupila sada", ["koncert","koncerta","koncertu","koncertom"], 0, "Za + винительный: za koncert.", "Za + accusative: za koncert."),
 ("tri sata pre nego što koncert treba da ___", ["počne","počeo","počinjanje","počinjem"], 0, "Da + настоящее, 3 л.: da počne.", "Da + present, 3rd person: da počne."),
 ("Tako mi i treba kada sve radim u ___ trenutku", ["posljednjem","posljednji","posljednje","posljednjeg"], 0, "Предложный падеж: u posljednjem trenutku.", "Locative: u posljednjem trenutku."),
 ("i jedva čekam da ___ sve ćelave", ["vidim","vidiš","vidi","videti"], 0, "Da + настоящее, 1 л.: da vidim.", "Da + present, 1st person: da vidim."),
],
}
