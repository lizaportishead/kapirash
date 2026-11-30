# В каждой строке первый вариант верный; ниже позиция верного ответа перемешивается.
SPEC = """
#7712154913525992724
M|Сколько изначально стоят два кольца?|How much are the two rings at first?|1400;1120;1280;2000|1400;1120;1280;2000|to će biti 1400|это будет 1400.|that will be 1400.
M|Какую скидку обещали на Чёрную пятницу?|What Black Friday discount was promised?|20%;10%;30%;50%|20%;10%;30%;50%|imate Black Friday popust, 20%|у вас скидка 20%.|you have a 20% discount.
M|Сколько на самом деле насчитала продавщица?|What total did the seller come up with?|1280;1120;1400;1000|1280;1120;1400;1000|to izađe 1280|выходит 1280.|which makes 1280.
M|Что показал телефон покупательницы?|What did the customer's phone show?|1120;1280;1400;1200|1120;1280;1400;1200|na telefonu piše 1120|на телефоне написано 1120.|the phone says 1120.
L|Evo, ja ću ova dva *prstena*.|кольца;браслета;кулона;часов|rings;bracelets;pendants;watches|Prsten — кольцо.|Prsten — a ring.
L|Da, da, da, *prekinuli* ste me.|перебили;позвали;забыли;спросили|interrupted;called;forgot;asked|Prekinuti — прервать, перебить.|Prekinuti — to interrupt.
L|Keš ili *kartica*?|карта;чек;монеты;перевод|card;receipt;coins;transfer|Kartica — банковская карта.|Kartica — a card.
L|Ali rekli ste da imate Black Friday *popust*, 20%.|скидка;подарок;товар;долг|discount;gift;item;debt|Popust — скидка.|Popust — a discount.
G|To je sa ___?|popustom;popust;popusta;popustu|Sa + творительный: sa popustom.|Sa + instrumental: sa popustom.
G|Ali zašto na ___ piše 1120?|telefonu;telefon;telefona;telefonom|Где? — предложный: na telefonu.|Where? — locative: na telefonu.
G|Pa, je l' možete da mi ___ koliko je 20% od 1400?|kažete;kažem;kaže;kazati|Da + настоящее, 2 л. мн. ч.: da mi kažete.|Da + present, 2nd pl.: da mi kažete.
G|Kao što rekoh, to će ___ 1400 minus 20%|biti;bude;bio;budu|Будущее время: će biti.|Future: će biti.

#7711782743381773589
M|Что девушка якобы забыла в машине?|What did the girl say she left in the car?|ожерелье;сумку;телефон;кольцо|a necklace;a bag;a phone;a ring|zaboravila sam jednu ogrlicu u kolima|я забыла одно ожерелье в машине.|I left a necklace in the car.
M|Что она говорит покупателю?|What does she tell the customer?|что у него 11 пальцев;что кольцо дешёвое;что магазин закрыт;что сегодня скидка|that they have 11 fingers;that the ring is cheap;that the shop is closed;that there is a discount|da li ste znali da imate 11 prstiju|вы знали, что у вас 11 пальцев?|did you know you have 11 fingers?
M|Что она отвечает на «покажите»?|What does she promise to do?|сейчас покажет;потом позвонит;вернёт деньги;уйдёт|show it now;call later;give a refund;leave|Sada ću da vam pokažem|сейчас я вам покажу.|I will show you now.
M|О чём её спрашивают в конце?|What is she asked at the end?|как она это сделала;где машина;сколько стоит;кто менеджер|how she did it;where the car is;how much it is;who the manager is|Kako si to uradila|как ты это сделала?|how did you do that?
L|E, *zaboravila* sam jednu ogrlicu u kolima|забыла;купила;продала;нашла|forgot;bought;sold;found|Zaboraviti — забыть.|Zaboraviti — to forget.
L|Dobar dan, da li ste znali da imate 11 *prstiju*?|пальцев;колец;рук;зубов|fingers;rings;hands;teeth|Prst — палец.|Prst — a finger.
L|Sada ću da vam *pokažem*.|покажу;расскажу;продам;отдам|show;tell;sell;give|Pokazati — показать.|Pokazati — to show.
L|ova 3 ćemo da *ostavimo* za kasnije|оставим;выбросим;купим;посчитаем|leave;throw away;buy;count|Ostaviti — оставить.|Ostaviti — to leave.
G|E, zaboravila sam jednu ogrlicu u ___|kolima;kola;kolu;kolom|U + предложный: u kolima (мн. ч.).|U + locative: u kolima (plural).
G|da li ste znali da imate 11 ___?|prstiju;prst;prsta;prsti|После 11 — родительный мн. ч.: prstiju.|After 11 — genitive plural: prstiju.
G|Znači imamo 1, 2, ova 3 ćemo da ostavimo za ___|kasnije;kasni;kasnom;kasno|Za kasnije — на потом.|Za kasnije — for later.
G|Kako si to ___?|uradila;uradio;uradilo;uraditi|Обращение к женщине: si uradila.|Addressing a woman: si uradila.

#7704739748316810516
M|Что просит покупательница, если угадает цену?|What does the customer ask for if she guesses?|небольшую скидку;подарок;кофе;ничего|a small discount;a gift;a coffee;nothing|hoćete mi dati mali popust|вы дадите мне небольшую скидку?|will you give me a little discount?
M|Из чего ожерелья?|What are the necklaces made of?|из альпаки;из золота;из серебра;из пластика|alpaca silver;gold;silver;plastic|dve velike ogrlice od alpake|два больших ожерелья из альпаки.|two big alpaca silver necklaces.
M|Какова её оценка за оба?|What is her estimate for both?|пять с половиной тысяч;три тысячи;две тысячи;шесть тысяч|five and a half thousand;three thousand;two thousand;six thousand|Moja procena je da je pet i po su zajedno|моя оценка: вместе пять с половиной.|my estimate is five and a half together.
M|Сколько в итоге она платит?|How much does she pay in the end?|4500;5500;1500;1000|4500;5500;1500;1000|vaš račun onda iznosi 4500|ваш счёт составляет 4500.|your bill comes to 4500.
L|hoćete mi dati mali *popust*|скидку;подарок;чек;пакет|discount;gift;receipt;bag|Popust — скидка.|Popust — a discount.
L|Ova je veća i ima više *detalja*|деталей;камней;цветов;колец|details;stones;colours;rings|Detalj — деталь.|Detalj — detail.
L|Bravo, *pogodili* ste!|угадали;ошиблись;купили;выбрали|guessed;were wrong;bought;chose|Pogoditi — угадать.|Pogoditi — to guess right.
L|Izvolite, hvala vam puno, *prijatno*!|всего хорошего;до завтра;извините;пожалуйста|have a nice day;see you tomorrow;sorry;you are welcome|Prijatno — всего хорошего.|Prijatno — have a nice day.
G|E, ako ___ cenu ove dve ogrlice, hoćete mi dati mali popust.|pogodim;pogodiš;pogodio;pogoditi|Ako + настоящее, 1 л.: ako pogodim.|Ako + present, 1st person: ako pogodim.
G|Znači ovako, imamo dve velike ogrlice od ___.|alpake;alpaka;alpaku;alpaki|Od + родительный: od alpake.|Od + genitive: od alpake.
G|Ova je ___ i ima više detalja|veća;veći;veće;velika|Сравнительная степень ж. р.: veća.|Feminine comparative: veća.
G|a ova je manja, ali opet jako ___|lepa;lep;lepo;lepe|Согласуется с ogrlica: lepa.|Agrees with ogrlica: lepa.

#7706225763875441941
M|Какие товары есть у продавщицы?|What goods does the seller have?|кольца из альпаки и нержавеющей стали;золотые цепи;часы;серьги из дерева|alpaca and stainless steel rings;gold chains;watches;wooden earrings|veliki izbor prstenja od alpake i nerđajućeg čelika|большой выбор колец из альпаки и нержавеющей стали.|a big choice of alpaca and stainless steel rings.
M|Что не так с кольцом по словам клиента?|What is wrong with the ring, according to the customer?|оно ему мало;оно велико;оно ржавое;оно дорогое|it is too small;it is too big;it is rusty;it is expensive|previše mi je mala|он мне слишком мал.|it is too small for me.
M|Что советует продавщица?|What does the seller advise?|не пихать руку, а открыть застёжку;купить другое;потереть мылом;вернуться завтра|not to push the hand through but open the clasp;buy another;use soap;come back tomorrow|nemojte gurati ruku kroz ovaj zatvor|не пихайте руку через эту застёжку.|do not push your hand through the clasp.
M|О чём спрашивает клиент про сталь?|What does the customer ask about the steel?|ржавеет ли она;сколько стоит;тяжёлая ли;блестит ли|whether it rusts;how much it costs;whether it is heavy;whether it shines|da li ovi od nerđajućeg čelika rđaju|эти из нержавеющей стали ржавеют?|do the stainless steel ones rust?
L|imate ispred sebe veliki *izbor* prstenja|выбор;размер;ящик;счёт|choice;size;box;bill|Izbor — выбор.|Izbor — choice.
L|nemojte *gurati* ruku kroz ovaj zatvor|пихать;мыть;поднимать;прятать|push;wash;lift;hide|Gurati — толкать, пихать.|Gurati — to push.
L|Kada biste uključili *mozak*|мозг;свет;телефон;голос|brain;light;phone;voice|Mozak — мозг.|Mozak — brain.
L|Izvinite, ali imate veću ovakvu, previše mi je *mala*|маленькое;дорогое;тяжёлое;красивое|small;expensive;heavy;pretty|Mala — маленькая.|Mala — small.
G|da imate ispred sebe veliki izbor prstenja od ___ i nerđajućeg čelika.|alpake;alpaka;alpaku;alpaki|Od + родительный: od alpake.|Od + genitive: od alpake.
G|da imate ispred sebe veliki izbor prstenja od alpake i nerđajućeg ___.|čelika;čelik;čeliku;čelikom|Родительный м. р.: čelika.|Genitive masculine: čelika.
G|nemojte gurati ___ kroz ovaj zatvor|ruku;ruka;ruci;rukom|Винительный: gurati ruku.|Accusative: gurati ruku.
G|shvatili bi da u ___ nerđajući postoji|reči;reč;reču;rečju|Где? — предложный: u reči.|Where? — locative: u reči.

#7708798083940863253
M|О чём просит покупательница?|What does the customer ask for?|разменять тысячу на крупные;продать кольцо;вернуть товар;дать скидку|change a thousand into bigger notes;sell a ring;return goods;give a discount|mi ukrupnite ovih hiljadu|разменяете мне эту тысячу на крупные.|change this thousand into bigger notes for me.
M|Почему продавщица соглашается?|Why does the seller agree?|им всегда нужна мелочь;ей скучно;это её подруга;так велел менеджер|they always need small change;she is bored;it is her friend;the manager told her to|nama uvek treba sitno svakako|нам мелочь всегда нужна.|we always need small change anyway.
M|Чего не хватает при подсчёте?|What is missing when counting?|ещё сотни;тысячи;монеты;чека|another hundred;a thousand;a coin;a receipt|fali još sto|не хватает ещё сотни.|another hundred is missing.
M|Что покупательница просит потом?|What does the customer ask next?|дать две купюры, добавив тысячу;вернуть всё;выписать чек;позвать менеджера|two thousand after adding another thousand;give it all back;write a receipt;call the manager|je l' biste mogli možda da mi date dve|не могли бы вы дать мне две.|could you give me two.
L|Aha, 1, 2, 3, 4, 5, 6, 7, 8, 9, *fali* još sto.|не хватает;осталось;лежит;прибавили|is missing;remains;lies;was added|Faliti — недоставать.|Faliti — to be missing.
L|nama uvek treba *sitno* svakako|мелочь;крупные;чеки;пакеты|small change;big notes;receipts;bags|Sitno — мелкие деньги.|Sitno — small change.
L|Je l' možete da *proverite* samo da li sam vam dala tačno?|проверить;потратить;спрятать;разменять|check;spend;hide;change|Proveriti — проверить.|Proveriti — to check.
L|Jao, *izvinite*, evo još to, eto, super.|извините;спасибо;привет;пока|excuse me;thank you;hi;bye|Izvinite — извините.|Izvinite — sorry.
G|Zdravo, je l' možete molim vas da mi ukrupnite ovih ___?|hiljadu;hiljada;hiljadi;hiljadom|Винительный: ovih hiljadu.|Accusative: ovih hiljadu.
G|E, mogu naravno, nama uvek ___ sitno svakako.|treba;trebaju;trebam;trebao|Treba — безличное: «нужно».|Treba — impersonal \"is needed\".
G|Je l' možete da proverite samo da li sam vam ___ tačno?|dala;dao;dalo;dati|Говорит женщина: sam dala.|A woman speaks: sam dala.
G|dala sam vam ___ i onda još ovaj hiljadu|hiljadu;hiljada;hiljade;hiljadi|Винительный: dala sam hiljadu.|Accusative: dala sam hiljadu.

#7711697528579738888
M|Про кого рассказывает героиня сначала?|Who does the girl talk about first?|про бывшего своей подруги;про маму;про учителя;про соседку|about her friend's ex;about her mum;about a teacher;about a neighbour|Pa ovog tvog|да этого твоего.|that guy of yours.
M|Что подруга говорит про него сначала?|What does the friend say about him at first?|что он её больше не интересует;что скучает;что звонит ему;что он милый|he does not interest her anymore;she misses him;she calls him;he is sweet|mene više ne interesuje|он меня больше не интересует.|he does not interest me anymore.
M|С кем был бывший?|Who was the ex with?|с какой-то блондинкой;с другом;с мамой;один|with some blonde;with a friend;with his mum;alone|neka plavuša|какая-то блондинка.|some blonde.
M|Где они были?|Where were they?|в магазине Kills из-за скидок;в кафе;в кино;на пляже|in the Kills shop because of sales;in a café;at the cinema;at the beach|U Kills radnji su bili|они были в магазине Kills.|they were in the Kills shop.
L|Ne stvarno, nemoj više da mi ga *spominješ*.|упоминаешь;звонишь;покупаешь;ищешь|mention;call;buy;look for|Spominjati — упоминать.|Spominjati — to mention.
L|Ne znam ko je, ali neka *plavuša*.|блондинка;брюнетка;продавщица;соседка|blonde;brunette;saleswoman;neighbour|Plavuša — блондинка.|Plavuša — a blonde.
L|Ima 30% *popusta* na sve proizvode|скидки;налога;выбора;долга|discount;tax;choice;debt|Popust — скидка.|Popust — discount.
L|Lepo je on mene *zamenio*.|заменил;позвал;простил;забыл|replaced;called;forgave;forgot|Zameniti — заменить.|Zameniti — to replace.
G|Znaš ___ sam vidjela?|koga;ko;kome;kim|Винительный одуш.: koga.|Accusative animate: koga.
G|S ___ je bio?|kim;ko;koga;kome|S + творительный: s kim.|S + instrumental: s kim.
G|40% popusta na ovu kremu za ___.|ruke;ruka;rukama;ruci|Za + винительный: za ruke.|Za + accusative: za ruke.
G|U Kills ___ su bili|radnji;radnja;radnju;radnjom|Где? — предложный: u radnji.|Where? — locative: u radnji.

#7712107781909744914
M|Почему друг не идёт на кофе?|Why will the friend not go for coffee?|не хочет тратить деньги;болен;занят;не любит кофе|he does not want to spend money;he is ill;he is busy;he dislikes coffee|Ne mogu da bacam pare|не могу бросаться деньгами.|I cannot throw money away.
M|Что он купил, по словам друга?|What did he buy, according to the friend?|квартиру в «Белграде на воде»;яхту;дом в горах;телефон|a flat in Belgrade Waterfront;a yacht;a mountain house;a phone|si kupio stan u Beogradu na vodi|ты купил квартиру в «Белграде на воде».|you bought a flat in Belgrade Waterfront.
M|Сколько он тратит на поездку в Японию?|How much does he spend on a trip to Japan?|5000 евро;500 евро;2000 динаров;1000 евро|5000 euros;500 euros;2000 dinars;1000 euros|da daš 5000 eura za putovanje u Japan|отдать 5000 евро за поездку в Японию.|give 5000 euros for a trip to Japan.
M|Что он отвечает про поездку в Белград?|What does he say about going to Belgrade?|не хочет тратить бензин;боится;поедет пешком;согласен|he will not waste fuel;he is afraid;he will walk;he agrees|da trošim gorivo|чтобы я тратил бензин?|waste fuel?
L|Ne mogu da bacam *pare*, nemam.|деньги;камни;слова;вещи|money;stones;words;things|Pare — деньги.|Pare — money.
L|Ma kakav bre BG, da trošim *gorivo*?|бензин;время;хлеб;воду|fuel;time;bread;water|Gorivo — топливо.|Gorivo — fuel.
L|Pa moram da *uštedim* malo?|сэкономить;потратить;заработать;украсть|save;spend;earn;steal|Uštedeti — сэкономить.|Uštedeti — to save.
L|Reče lik koji je kupio novo auto iz *fabrike*.|завода;магазина;гаража;банка|factory;shop;garage;bank|Fabrika — фабрика, завод.|Fabrika — factory.
G|A idemo na ___?|kafu;kafa;kafe;kafi|Куда? — винительный: na kafu.|Where to? — accusative: na kafu.
G|Kako nemaš? Pa sad si mi rekao da si kupio stan u Beogradu na ___.|vodi;voda;vodu;vode|Na + предложный: na vodi.|Na + locative: na vodi.
G|E, ajde da skoknemo do ___.|BG-a;BG-u;BG;BG-om|Do + родительный: do BG-a.|Do + genitive: do BG-a.
G|Pa ja imam pare za ___ da odem do Beograda|gorivo;goriva;gorivu;gorivom|Za + винительный: za gorivo.|Za + accusative: za gorivo.

#7700649271883762964
M|Сколько девушки дружат?|How long have the girls been friends?|пять месяцев;пять лет;год;неделю|five months;five years;a year;a week|Pet meseci|пять месяцев.|five months.
M|Какую тайну раскрывает первая?|What secret does the first girl reveal?|что парень подруги ей писал;что списала;что переезжает;что потеряла деньги|that her friend's boyfriend was texting her;that she cheated;that she is moving;that she lost money|on je meni pisao|он мне писал.|he was writing to me.
M|Что отвечает вторая?|What does the second girl answer?|что сама переписывалась с парнем подруги;что рада;что не верит;что уходит|that she had been texting her friend's boyfriend;she is glad;she does not believe it;she is leaving|Ja sam pisala sa tvojim|я переписывалась с твоим.|I was texting yours.
M|Что ведущий говорит в конце?|What does the host say at the end?|что разрушил дружбу;что они помирились;что конкурс закончен;что они сёстры|that he broke a friendship;that they made up;that the contest is over;that they are sisters|sad sam rasturio prijateljstvo|теперь я разрушил дружбу.|now I broke a friendship.
L|Reci mi najveću *tajnu* koju nisi rekla drugarici.|тайну;шутку;песню;просьбу|secret;joke;song;request|Tajna — тайна.|Tajna — a secret.
L|Ali bilo mi je jako *glupo* da ti kažem|неловко;весело;легко;страшно|awkward;fun;easy;scary|Glupo mi je — мне неловко.|Glupo mi je — I feel awkward.
L|Ja sam pisala sa tvojim, baš si ispala *dvolična*.|двуличной;доброй;смелой;весёлой|two-faced;kind;brave;cheerful|Dvoličan — двуличный.|Dvoličan — two-faced.
L|Ok, ok, *rasturam* veze|разбиваю;создаю;ищу;считаю|break up;create;look for;count|Rasturati — разрушать.|Rasturati — to break up.
G|Reci mi najveću tajnu koju nisi rekla ___.|drugarici;drugarica;drugaricu;drugaricom|Кому? — дательный: drugarici.|To whom? — dative: drugarici.
G|Pa, dok si bila sa ___, i kad si bila s Pavlom kod njega|Markom;Marko;Marka;Marku|Sa + творительный: sa Markom.|Sa + instrumental: sa Markom.
G|Nije do mene, to je do tvog ___.|dečka;dečko;dečku;dečkom|Do + родительный: do tvog dečka.|Do + genitive: do tvog dečka.
G|Koliko dugo se ___?|družite;družim;druži;družio|2 л. мн. ч.: vi se družite.|2nd pl.: vi se družite.

#7701021845222460673
M|Сколько лет парни дружат?|How long have the guys been friends?|около года;пять лет;месяц;десять лет|about a year;five years;a month;ten years|Pa neki godinu dana|ну, около года.|well, about a year.
M|Какую тайну раскрывает один из них?|What secret does one of them reveal?|что девушка друга клеила его;что разбил машину;что должен денег;что бросил учёбу|that his friend's girlfriend was flirting with him;that he crashed a car;that he owes money;that he quit studying|ona je mene muvala|она меня клеила.|she was flirting with me.
M|Обижается ли друг?|Is the friend upset?|нет, ему не мешает;да, очень;уходит;плачет|no, he does not mind;yes, very;he leaves;he cries|ne smeta mi|мне не мешает.|I do not mind.
M|Чем заканчивается тест?|How does the test end?|они остаются лучшими друзьями;они ссорятся;они расходятся;они дерутся|they stay best friends;they quarrel;they part;they fight|Znači, vi ćete ostati najbolji drugari|значит, вы останетесь лучшими друзьями?|so you will stay best friends?
L|Reci mi *tajnu* koju nikad nisi rekao svom drugaru.|тайну;правду;историю;шутку|secret;truth;story;joke|Tajna — тайна.|Tajna — a secret.
L|Ništa ne *kriješ* od njega?|скрываешь;берёшь;ждёшь;просишь|hide;take;wait;ask|Kriti — скрывать.|Kriti — to hide.
L|ona je mene *muvala*.|клеила;учила;звала;обижала|flirted with;taught;called;hurt|Muvati — клеить.|Muvati — to flirt.
L|Pa, ima jedno *četiri* meseca.|четыре;пять;три;десять|four;five;three;ten|Četiri — четыре.|Četiri — four.
G|Reci mi tajnu koju nikad nisi rekao svom ___.|drugaru;drugar;drugara;drugarom|Кому? — дательный: svom drugaru.|To whom? — dative: svom drugaru.
G|Pa pre nego što si bio u vezi s ___, ona je mene muvala.|Marijom;Marija;Mariju;Marije|S + творительный: s Marijom.|S + instrumental: s Marijom.
G|Ništa ne kriješ od ___?|njega;on;njemu;njim|Od + родительный: od njega.|Od + genitive: od njega.
G|To je bilo pre ___, sad su u vezi|veze;veza;vezu;vezi|Pre + родительный: pre veze.|Pre + genitive: pre veze.

#7688673726778379541
M|Что ждёт того, кто нажмёт красную кнопку?|What awaits whoever presses the red button?|особое испытание;штраф;подарок сразу;ничего|a special challenge;a fine;a gift at once;nothing|čeka poseban izazov|ждёт особое испытание.|a special challenge awaits.
M|Что нужно принести?|What has to be brought?|полный стакан воды;кофе;сок;хлеб|a full glass of water;coffee;juice;bread|Ako mi doneseš punu čašu vode|если принесёшь мне полный стакан воды.|if you bring me a full glass of water.
M|Сколько минут даётся?|How many minutes are given?|2;5;10;1|2;5;10;1|za 2 minuta|за 2 минуты.|in 2 minutes.
M|Что можно выиграть?|What can be won?|100 евро;200 евро;50 евро;телефон|100 euros;200 euros;50 euros;a phone|osvajaš 100 evra|выиграешь 100 евро.|you win 100 euros.
L|Prvu osobu koja stisne crveno *dugme*|кнопку;дверь;лампу;ручку|button;door;lamp;pen|Dugme — кнопка.|Dugme — a button.
L|Ja sam malo *žedan*.|хочу пить;хочу есть;устал;замёрз|thirsty;hungry;tired;cold|Žedan — испытывающий жажду.|Žedan — thirsty.
L|da li će neko skupiti dovoljno *hrabrosti*|смелости;денег;времени;сил|courage;money;time;strength|Hrabrost — смелость.|Hrabrost — courage.
L|imali smo *sreće* da je bila blizu kafića|повезло;жарко;скучно;поздно|luck;heat;boredom;lateness|Imati sreće — везти.|Imati sreće — to be lucky.
G|Prvu osobu koja stisne crveno dugme čeka poseban ___.|izazov;izazova;izazovu;izazovom|Именительный: poseban izazov.|Nominative: poseban izazov.
G|Ako mi doneseš punu čašu ___|vode;voda;vodu;vodi|Чего? — родительный: čašu vode.|Genitive: a glass of water.
G|Izvinite, može puna čaša ___?|vode;voda;vodu;vodom|Родительный: čaša vode.|Genitive: čaša vode.
G|da je bila blizu ___.|kafića;kafić;kafiću;kafićem|Blizu + родительный: blizu kafića.|Blizu + genitive.

#7713543344017673493
M|Какое обещание делает Лука?|What does Luka promise?|купить то, что нарисуют;заплатить 200 евро;подвезти;накормить|to buy whatever is drawn;to pay 200 euros;to give a ride;to feed|Šta god nacrtate, to vam kupimo|что нарисуете, то и купим.|whatever you draw, we will buy it.
M|Что рисует дедушка?|What does the old man draw?|дерево для растопки;дом;машину;собаку|a tree for firewood;a house;a car;a dog|Za loženje|для растопки.|for heating.
M|Сколько лет Баки?|How old is Baki?|79;69;89;59|79;69;89;59|Koliko vi imate godina? 79|сколько вам лет? 79.|how old are you? 79.
M|Сколько лет он был женат?|How long was he married?|сорок с лишним;двадцать;десять;пятьдесят пять|over forty;twenty;ten;fifty-five|40 i nešto godina|сорок с чем-то лет.|forty-something years.
L|A vi *živite* sami ili?|живёте;работаете;гуляете;спите|live;work;walk;sleep|Živeti — жить.|Živeti — to live.
L|Jeste imali neku kućnog *ljubimca*?|питомца;соседа;друга;врача|pet;neighbour;friend;doctor|Kućni ljubimac — домашний питомец.|Kućni ljubimac — a pet.
L|Biće *topla* zima.|тёплая;холодная;долгая;снежная|warm;cold;long;snowy|Topao — тёплый.|Topao — warm.
L|Znači, *ljubav* sve spašava.|любовь;работа;удача;деньги|love;work;luck;money|Ljubav — любовь.|Ljubav — love.
G|A šta ćemo da radimo s ___?|drvetom;drvo;drveta;drvetu|S + творительный: s drvetom.|S + instrumental: s drvetom.
G|Koliko dugo ste bili u braku sa ___?|ženom;žena;ženu;ženi|Sa + творительный: sa ženom.|Sa + instrumental: sa ženom.
G|Do kraja ___?|zime;zima;zimu;zimi|Do + родительный: do kraja zime.|Do + genitive: do kraja zime.
G|Koliko vi imate ___?|godina;godinu;godine;godini|Koliko + родительный мн. ч.: godina.|Koliko + genitive plural: godina.

#7712445492554222869
M|Что означает MUP?|What does MUP stand for?|Министерство внутренних дел;Министерство обороны;Почта Сербии;Налоговая|Ministry of Internal Affairs;Ministry of Defence;Serbian Post;Tax office|Ministarstvo unutrašnjih poslova|Министерство внутренних дел.|Ministry of Internal Affairs.
M|Что означает PDV?|What does PDV stand for?|налог на добавленную стоимость;пенсионный фонд;дорожный сбор;страховка|value added tax;pension fund;road toll;insurance|Porez na dodatu vrednost|налог на добавленную стоимость.|value added tax.
M|Какая аббревиатура оказалась самой трудной?|Which abbreviation was the hardest?|REM;RTS;EPS;BIA|REM;RTS;EPS;BIA|REM je mnogo težak|REM очень сложный.|REM is very hard.
M|Сколько евро дают за неполный ответ?|How many euros are given for the near answer?|50;100;20;10|50;100;20;10|možemo da damo 50 evra za ovo|за это можем дать 50 евро.|we can give 50 euros for this.
L|Ovo je malo *teže* sad.|сложнее;легче;длиннее;быстрее|harder;easier;longer;faster|Teži — тяжелее, сложнее.|Teže — harder.
L|*Porez* na dodatu vrednost.|налог;фонд;счёт;банк|tax;fund;bill;bank|Porez — налог.|Porez — tax.
L|Penzijsko i invalidsko *osiguranje*.|страхование;пособие;учреждение;удостоверение|insurance;benefit;institution;certificate|Osiguranje — страхование.|Osiguranje — insurance.
L|Nije za emitovanje, ali si negde *blizu*.|близко;далеко;внизу;впереди|close;far;below;ahead|Blizu — близко.|Blizu — close.
G|Ministarstvo unutrašnjih ___.|poslova;posao;poslovi;poslu|Родительный мн. ч.: poslova.|Genitive plural: poslova.
G|Porez na ___ vrednost.|dodatu;dodata;dodate;dodatoj|Na + винительный ж. р.: dodatu vrednost.|Na + accusative feminine.
G|Republički fond za zdravstveno ___.|osiguranje;osiguranja;osiguranju;osiguranjem|Za + винительный ср. р.|Za + accusative neuter.
G|Za elektronske ___.|medije;mediji;medija;medijima|Za + винительный мн. ч.|Za + accusative plural.

#7703953710753402133
M|Столица Египта?|Capital of Egypt?|Каир;Александрия;Луксор;Асуан|Cairo;Alexandria;Luxor;Aswan|Glavni grad Egipta? Kairo|столица Египта? Каир.|capital of Egypt? Cairo.
M|Какое насекомое пьёт кровь?|Which insect drinks blood?|комар;муха;пчела;муравей|a mosquito;a fly;a bee;an ant|Komarac|комар.|a mosquito.
M|Откуда участники квиза?|Where are the participants from?|из Боснии;из Хорватии;из Черногории;из Словении|from Bosnia;from Croatia;from Montenegro;from Slovenia|Iz Bosne|из Боснии.|from Bosnia.
M|Из какого растения делают попкорн?|What plant is popcorn made from?|из кукурузы;из пшеницы;из риса;из гороха|corn;wheat;rice;peas|Kukuruz|кукуруза.|corn.
L|Naša najpoznatija *planina*?|гора;река;страна;песня|mountain;river;country;song|Planina — гора.|Planina — mountain.
L|Insekt koji pije *krv*?|кровь;воду;нектар;молоко|blood;water;nectar;milk|Krv — кровь.|Krv — blood.
L|Najveća *životinja* na planeti?|животное;растение;город;озеро|animal;plant;city;lake|Životinja — животное.|Životinja — animal.
L|Voće sa dlakavom *korom*?|кожурой;косточкой;мякотью;листьями|skin;stone;pulp;leaves|Kora — кожура.|Kora — peel.
G|Glavni grad ___?|Egipta;Egipat;Egiptu;Egiptom|Родительный: grad чего? — Egipta.|Genitive: Egipta.
G|Nismo iz Srbije. A odakle ste? Iz ___.|Bosne;Bosna;Bosnu;Bosni|Iz + родительный: iz Bosne.|Iz + genitive: iz Bosne.
G|Da li znaš biljku od koje se prave ___?|kokice;kokica;kokicama;kokicu|Именительный мн. ч.: prave se kokice.|Nominative plural: kokice.
G|Najviša planina i vrh u ___?|Africi;Afrika;Afriku;Afrikom|Где? — предложный: u Africi.|Where? — locative: u Africi.

#7702511884808867080
M|Куда она едет?|Where is she going?|в свою деревню;на море;в Америку;в Белград|to her village;to the seaside;to America;to Belgrade|idemo na moje selo|мы едем в мою деревню.|we are going to my village.
M|Что сказала бабушка?|What did grandma say?|что внучка похорошела;что похудела;что выросла;что устала|that she has become prettier;that she lost weight;that she grew;that she is tired|rekla i da sam se prolepšala|сказала, что я похорошела.|said I had become prettier.
M|Кто встречает её каждый раз?|Who greets her every time?|коровы;собаки;соседи;куры|cows;dogs;neighbours;hens|ove krave koje me svaki put dočekaju|коровы, которые каждый раз меня встречают.|cows that greet me every time.
M|Что сняли со стены в доме?|What was taken down from the wall?|чучело кабана;картину;часы;ковёр|a stuffed wild boar;a painting;a clock;a rug|prepariranu divlju svinju su skinuli sa zida|чучело кабана сняли со стены.|they took the stuffed boar off the wall.
L|toliko mi je drago da je sada *sunčano*|солнечно;холодно;темно;ветрено|sunny;cold;dark;windy|Sunčano — солнечно.|Sunčano — sunny.
L|čisto malo da se prošetam i uhvatim *zalazak* sunca|закат;восход;луч;тень|sunset;sunrise;ray;shadow|Zalazak sunca — закат.|Zalazak sunca — sunset.
L|našla sam neku staru izduvanu *loptu*|мяч;куклу;книгу;куртку|ball;doll;book;jacket|Lopta — мяч.|Lopta — ball.
L|moja baba ne deli *komplimente* tek tako|комплименты;деньги;советы;конфеты|compliments;money;advice;sweets|Kompliment — комплимент.|Kompliment — compliment.
G|I danas idemo na moje ___|selo;sela;selu;selom|Куда? — винительный ср. р.: na selo.|Where to? — accusative neuter: na selo.
G|I prvo sam naravno otišla kod ___|babe;baba;babu;babi|Kod + родительный: kod babe.|Kod + genitive: kod babe.
G|Prošli put kada sam bila na selu ___ je kiša|padala;padao;padalo;padati|Согласуется с kiša (ж. р.): padala.|Agrees with kiša (fem.): padala.
G|jer se sljedeći put vidimo tek za ___.|Božić;Božića;Božiću;Božićem|Za + винительный: za Božić.|Za + accusative: za Božić.

#7713290955125706002
M|Где отмечают День благодарения?|Where is Thanksgiving celebrated?|в Нови-Саде;в Америке;в Белграде;в Бостоне|in Novi Sad;in America;in Belgrade;in Boston|nego u Novom Sadu|а в Нови-Саде.|but in Novi Sad.
M|Что нужно было угадать?|What had to be guessed?|сколько денег в банке;вес индейки;имя гостя;год|how much money was in the jar;the turkey's weight;a guest's name;the year|koliko para se nalazi u tegli|сколько денег в банке.|how much money is in the jar.
M|Что получила победившая команда?|What did the winning team get?|бутылку виски;100 долларов;торт;билеты|a bottle of whisky;100 dollars;a cake;tickets|osvojila flašu viskija|получила бутылку виски.|won a bottle of whisky.
M|Какая сумма была в банке?|What sum was in the jar?|3342 доллара;5000 долларов;100 долларов;2000 долларов|3342 dollars;5000 dollars;100 dollars;2000 dollars|tačna suma je 3342 dolara|точная сумма — 3342 доллара.|the exact sum is 3342 dollars.
L|A *nered* u mom stanu zanemarite|беспорядок;ремонт;запах;шум|mess;renovation;smell;noise|Nered — беспорядок.|Nered — mess.
L|na ulazu se nalazila *tegla* sa parama|банка;коробка;ваза;сумка|jar;box;vase;bag|Tegla — банка.|Tegla — jar.
L|nisam mislila da će stvarno ispeći *ćurku*|индейку;курицу;утку;рыбу|turkey;chicken;duck;fish|Ćurka — индейка.|Ćurka — turkey.
L|da sam *zahvalna* na zdravlju|благодарна;уверена;рада;удивлена|grateful;sure;glad;surprised|Zahvalan — благодарный.|Zahvalan — grateful.
G|A nered u mom ___ zanemarite|stanu;stan;stana;stanom|Где? — предложный: u mom stanu.|Where? — locative: u mom stanu.
G|jer sam sve ispomerala za ovu slatkicu koju smo juče spasili sa ___.|ulice;ulica;ulicu;ulici|Sa + родительный (откуда): sa ulice.|Sa + genitive (from): sa ulice.
G|a pobednička grupa je ___ flašu viskija|osvojila;osvojio;osvojilo;osvojiti|Согласуется с grupa (ж. р.): osvojila.|Agrees with grupa (fem.): osvojila.
G|na svim prilikama koje su mi se ___|pružile;pružili;pružila;pružio|Согласуется с prilike (ж. р. мн.): pružile.|Agrees with prilike (fem. pl.): pružile.
"""
Q = {}
n = 0
for line in SPEC.strip().split('\n'):
    line = line.strip()
    if not line: continue
    if line.startswith('#'):
        vid = line[1:]; Q[vid] = {'M': [], 'L': [], 'G': []}; continue
    p = line.replace('\\"', '"').split('|'); kind = p[0]; n += 1
    def mix(o, a):
        o = o.split(';'); k = a % len(o); r = o[1:]; r.insert(k, o[0]); return r, k
    a = (n * 7 + n // 3) % 4
    if kind == 'M':
        _, qr, qe, orr, oe, quote, er, ee = p
        x, k = mix(orr, a); y, _k = mix(oe, a); Q[vid]['M'].append((qr, qe, x, y, k, quote, er, ee))
    elif kind == 'L':
        _, q, orr, oe, er, ee = p
        x, k = mix(orr, a); y, _k = mix(oe, a); Q[vid]['L'].append((q, x, y, k, er, ee))
    else:
        _, q, o, er, ee = p
        x, k = mix(o, a); Q[vid]['G'].append((q, x, k, er, ee))
