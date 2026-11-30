# (start, end, sr, ru, en); a segment is split between its sentences in proportion to their length
CUES = {}
def seg(a, b, parts):
    tot = sum(len(p[0]) for p in parts); t = a; out = []
    for p in parts:
        d = (b - a) * len(p[0]) / tot
        out.append((round(t, 2), round(t + d, 2), p[0], p[1], p[2])); t += d
    return out
def clip(i, *segs):
    CUES[i] = [c for s in segs for c in s]

def L(a, b, sr, ru, en): return [(a, b, sr, ru, en)]
def P(sr, ru, en): return (sr, ru, en)


# loverosie — Black Friday
clip('7712154913525992724',
 L(0.0, 1.52, "Evo, ja ću ova dva prstena.", "Вот, я возьму эти два кольца.", "Here, I will take these two rings."),
 L(2.08, 3.84, "Važi, to će biti 1400.", "Хорошо, это будет 1400.", "Okay, that will be 1400."),
 L(4.58, 8.5, "Ali rekli ste da imate Black Friday popust, 20%.", "Но вы сказали, что у вас скидка на Чёрную пятницу, 20%.", "But you said you have a Black Friday discount, 20%."),
 L(9.32, 21.18, "Da, da, da, prekinuli ste me. Kao što rekoh, to će biti 1400 minus 20%, to izađe 1280.", "Да, да, да, вы меня перебили. Как я и сказала, это будет 1400 минус 20%, выходит 1280.", "Yes, yes, yes, you interrupted me. As I said, that is 1400 minus 20%, which makes 1280."),
 L(21.9, 23.36, "To je sa popustom?", "Это со скидкой?", "Is that with the discount?"),
 L(24.6, 25.36, "Da.", "Да.", "Yes."),
 L(25.94, 28.72, "Ali zašto na telefonu piše 1120?", "Но почему на телефоне написано 1120?", "But why does the phone say 1120?"),
 L(29.74, 33.42, "Pa, je l' možete da mi kažete koliko je 20% od 1400?", "Ну, можете мне сказать, сколько это 20% от 1400?", "Well, can you tell me how much 20% of 1400 is?"),
 L(35.78, 36.78, "Ne znam.", "Не знаю.", "I do not know."),
 L(37.2, 40.3, "Znači da će biti 1280. Keš ili kartica?", "Значит, будет 1280. Наличными или картой?", "So it will be 1280. Cash or card?"),
)

# loverosie — jedanaest prstiju
clip('7711782743381773589',
 L(0.0, 3.78, "E, zaboravila sam jednu ogrlicu u kolima, mala, samo dok je donesem.", "Эй, я забыла одно ожерелье в машине, маленькая, я только принесу его.", "Hey, I left a necklace in the car, little one, just let me bring it."),
 L(3.96, 5.2, "Važi, važi, ajde, ajde, idi.", "Хорошо, хорошо, давай, давай, иди.", "Okay, okay, come on, go."),
 L(6.04, 9.42, "Dobar dan, da li ste znali da imate 11 prstiju?", "Добрый день, а вы знали, что у вас 11 пальцев?", "Good day, did you know you have 11 fingers?"),
 L(9.74, 10.88, "Sada ću da vam pokažem.", "Сейчас я вам покажу.", "I will show you now."),
 L(11.22, 24.26, "Znači imamo 1, 2, ova 3 ćemo da ostavimo za kasnije, 4, 5, 6, 7, 8, 9, 10, 11.", "Значит, у нас 1, 2, эти 3 оставим на потом, 4, 5, 6, 7, 8, 9, 10, 11.", "So we have 1, 2, we will leave these 3 for later, 4, 5, 6, 7, 8, 9, 10, 11."),
 L(25.32, 26.24, "Kako si to uradila?", "Как ты это сделала?", "How did you do that?"),
 L(26.54, 27.5, "Ma ajde, idi tamo!", "Да ладно, иди отсюда!", "Oh come on, go over there!"),
)

# loverosie — pogodi cenu
clip('7704739748316810516',
 L(0.0, 4.22, "E, ako pogodim cenu ove dve ogrlice, hoćete mi dati mali popust?", "Эй, если я угадаю цену этих двух ожерелий, вы дадите мне небольшую скидку?", "Hey, if I guess the price of these two necklaces, will you give me a little discount?"),
 L(4.8, 5.62, "Pa ajde.", "Ну давай.", "Well, go on."),
 L(6.56, 7.68, "E, dobro, da vidimo.", "Ладно, посмотрим.", "Okay, let us see."),
 L(7.92, 11.06, "Znači ovako, imamo dve velike ogrlice od alpake.", "Значит так, у нас два больших ожерелья из альпаки.", "So, we have two big necklaces made of alpaca silver."),
 L(11.84, 15.76, "Ova je veća i ima više detalja, što znači da je sigurno skuplja.", "Это больше и на нём больше деталей, значит, оно наверняка дороже.", "This one is bigger and has more details, which means it is surely more expensive."),
 L(15.98, 21.58, "Znači to je nekih tri hiljade, a ova je manja, ali opet jako lepa, znači da je dve i po.", "Значит, это примерно три тысячи, а это меньше, но тоже очень красивое, значит, две с половиной.", "So that is about three thousand, and this one is smaller but still very pretty, so two and a half."),
 L(22.02, 24.48, "Moja procena je da je pet i po su zajedno.", "Моя оценка: вместе пять с половиной.", "My estimate is five and a half together."),
 L(25.0, 26.68, "Bravo, pogodili ste!", "Браво, вы угадали!", "Bravo, you guessed it!"),
 L(27.34, 27.88, "Stvarno!", "Правда!", "Really!"),
 L(27.88, 33.64, "Da! Ajde onda, dajem vam popust 1000 i vaš račun onda iznosi 4500.", "Да! Тогда давайте, делаю вам скидку 1000, и ваш счёт составляет 4500.", "Yes! All right then, I give you a 1000 discount and your bill comes to 4500."),
 L(34.84, 37.16, "Izvolite, hvala vam puno, prijatno!", "Пожалуйста, большое спасибо, всего хорошего!", "Here you go, thank you very much, have a nice day!"),
 L(38.46, 45.36, "Aha, znači jedna ogrlica je 1500, dve su tri i meni 1500. Nije loše.", "Ага, значит, одно ожерелье — 1500, два — три тысячи, и мне 1500. Неплохо.", "Aha, so one necklace is 1500, two are three, and 1500 for me. Not bad."),
)

# loverosie — prstenje od nerđajućeg čelika
clip('7706225763875441941',
 L(0.82, 12.02, "Dobar dan. Dobar dan, da li imate prstenje? Da li imamo prstenje? Pa kada biste otvorili oči, možda bi videli, ovaj, da imate ispred sebe veliki izbor prstenja od alpake i nerđajućeg čelika.", "Добрый день. Добрый день, у вас есть кольца? Есть ли у нас кольца? Если бы вы открыли глаза, может, увидели бы, что перед вами большой выбор колец из альпаки и нержавеющей стали.", "Good day. Good day, do you have rings? Do we have rings? If you opened your eyes you might see that there is a big choice of alpaca and stainless steel rings in front of you."),
 L(13.24, 28.74, "Izvinite, ali imate veću ovakvu, previše mi je mala. A, nemojte da brinete, one se otvaraju. Pa neće. Pa jeste glupi, one se otvaraju, nemojte gurati ruku kroz ovaj zatvor, otvaraju se, otvorite pa ćete ih onda moći staviti na vašu ruku. Hvala.", "Извините, а у вас есть такой побольше, этот мне слишком мал. А, не волнуйтесь, они раскрываются. Не раскроется. Да вы глупый, они раскрываются, не пихайте руку через эту застёжку, они открываются, откройте, и тогда сможете надеть на руку. Спасибо.", "Excuse me, do you have a bigger one like this, it is too small for me. Oh, do not worry, they open. It will not. Are you silly, they open, do not push your hand through the clasp, they open, open it and then you can put it on your wrist. Thank you."),
 L(28.74, 31.64, "A izvinite, da li ovi od nerđajućeg čelika rđaju?", "А извините, эти из нержавеющей стали ржавеют?", "Excuse me, do the stainless steel ones rust?"),
 L(31.86, 34.24, "Da li od nerđajućeg čelika rđaju?", "Ржавеют ли из нержавеющей стали?", "Do the stainless steel ones rust?"),
 L(34.52, 39.44, "Kada biste uključili mozak, samo na jednu sekundu, shvatili bi da u reči nerđajući postoji „ne“.", "Если бы вы включили мозг хоть на секунду, поняли бы, что в слове «нержавеющий» есть «не».", "If you switched your brain on for just a second, you would realise the word \"nerđajući\" contains \"ne\"."),
 L(39.72, 42.22, "Što znači, da, ne rđa.", "А это значит, да, не ржавеет.", "Which means, yes, it does not rust."),
)

# loverosie — sitno za hiljadu
clip('7708798083940863253',
 L(0.0, 2.92, "Zdravo, je l' možete molim vas da mi ukrupnite ovih hiljadu?", "Здравствуйте, не могли бы вы, пожалуйста, разменять эту тысячу на крупные?", "Hello, could you please change this thousand into bigger notes for me?"),
 L(3.44, 6.52, "E, mogu naravno, nama uvek treba sitno svakako.", "Конечно, могу, нам мелочь всегда нужна.", "Of course I can, we always need small change anyway."),
 L(6.94, 8.18, "Evo, evo izvolite.", "Вот, вот, пожалуйста.", "Here, here you go."),
 L(8.68, 9.58, "E, hvala.", "Спасибо.", "Thanks."),
 L(9.8, 12.4, "Je l' možete da proverite samo da li sam vam dala tačno?", "Можете только проверить, правильно ли я вам дала?", "Can you just check whether I gave you the right amount?"),
 L(13.36, 19.12, "Aha, 1, 2, 3, 4, 5, 6, 7, 8, 9, fali još sto.", "Ага, 1, 2, 3, 4, 5, 6, 7, 8, 9, не хватает ещё сотни.", "Aha, 1, 2, 3, 4, 5, 6, 7, 8, 9, another hundred is missing."),
 L(19.6, 23.76, "Jao, izvinite, evo još to, eto, super.", "Ой, извините, вот ещё, отлично.", "Oh, sorry, here is the rest, great."),
 L(23.76, 29.96, "A, u stvari, je l' biste mogli možda da mi date dve, dala sam vam hiljadu i onda još ovaj hiljadu i to je to?", "А вообще, не могли бы вы дать мне две тысячи: я дала вам тысячу и ещё вот эту тысячу, и всё?", "Actually, could you give me two thousand instead: I gave you a thousand and then this thousand too, and that is it?"),
 L(32.12, 35.88, "A, može. Može, da. Evo ga.", "А, можно. Да, можно. Вот.", "Oh, sure. Sure, yes. Here it is."),
 L(37.14, 38.02, "Hvala, prijatno!", "Спасибо, всего хорошего!", "Thanks, have a nice day!"),
)

# Željko — drugarica i bivši
clip('7711697528579738888',
 L(0.0, 1.32, "Znaš koga sam vidjela?", "Знаешь, кого я видела?", "Guess who I saw?"),
 L(1.62, 1.98, "Koga?", "Кого?", "Who?"),
 L(2.14, 3.0, "Pa ovog tvog.", "Да этого твоего.", "That guy of yours."),
 L(3.34, 5.2, "Ti bar znaš, ono, mene više ne interesuje.", "Ты же знаешь, он меня больше не интересует.", "You know he does not interest me anymore."),
 L(5.3, 6.6, "Mhm, sigurno.", "Ага, конечно.", "Mhm, sure."),
 L(6.68, 8.38, "Ne stvarno, nemoj više da mi ga spominješ.", "Нет, правда, больше не упоминай его при мне.", "No, really, do not mention him to me anymore."),
 L(8.66, 9.02, "Dobro.", "Ладно.", "Okay."),
 L(9.48, 10.78, "Nego, s kim je bio?", "Кстати, с кем он был?", "By the way, who was he with?"),
 L(11.14, 12.74, "A ipak te interesuje, a?", "Всё-таки интересует, да?", "So it does interest you after all, huh?"),
 L(12.86, 14.46, "S kim je bio, devojko, pričaj.", "С кем он был, подруга, рассказывай.", "Who was he with, girl, tell me."),
 L(14.62, 16.36, "Ne znam ko je, ali neka plavuša.", "Не знаю, кто она, но какая-то блондинка.", "I do not know who she is, some blonde."),
 L(16.52, 18.06, "Znači Magdalena, dobro.", "Значит, Магдалена, хорошо.", "So Magdalena, fine."),
 L(22.58, 23.24, "A gde je bio?", "А где он был?", "And where was he?"),
 L(23.64, 27.1, "U Kills radnji su bili, verovatno sad zbog ovog popusta o Black Friday.", "Они были в магазине Kills, наверное, из-за этой скидки на Чёрную пятницу.", "They were in the Kills shop, probably because of this Black Friday discount."),
 L(27.1, 31.26, "Ima 30% popusta na sve proizvode i 40% popusta na ovu kremu za ruke.", "Там скидка 30% на все товары и 40% на этот крем для рук.", "There is a 30% discount on all products and 40% off this hand cream."),
 L(34.84, 36.3, "Lepo je on mene zamenio.", "Быстро же он нашёл мне замену.", "He replaced me nicely."),
)

# Željko — štedljivi drugar
clip('7712107781909744914',
 L(0.0, 1.0, "A idemo na kafu?", "Пойдём на кофе?", "Shall we go for a coffee?"),
 L(1.06, 2.4, "Ne mogu da bacam pare, nemam.", "Не могу бросаться деньгами, у меня нет.", "I cannot throw money away, I do not have any."),
 L(2.74, 5.8, "Kako nemaš? Pa sad si mi rekao da si kupio stan u Beogradu na vodi.", "Как нет? Ты же только что сказал мне, что купил квартиру в «Белграде на воде».", "What do you mean you have none? You just told me you bought a flat in Belgrade Waterfront."),
 L(5.9, 7.06, "E, a mogli bi do bioskopa?", "Эй, а могли бы сходить в кино?", "Hey, we could go to the cinema?"),
 L(7.24, 9.52, "Da dam 2000 dinara za bioskop, ne pada mi na pamet.", "Отдать 2000 динаров за кино — даже не подумаю.", "Give 2000 dinars for the cinema? No way."),
 L(9.7, 12.58, "A nije ti mnogo da daš 5000 eura za putovanje u Japan?", "А тебе не жалко отдать 5000 евро за поездку в Японию?", "And is it not a lot to give 5000 euros for a trip to Japan?"),
 L(12.88, 14.54, "E, ajde da skoknemo do BG-a.", "Эй, давай смотаемся в Белград.", "Hey, let us pop over to Belgrade."),
 L(14.72, 16.52, "Ma kakav bre BG, da trošim gorivo?", "Какой ещё Белград, чтобы я тратил бензин?", "What Belgrade, and waste fuel?"),
 L(16.74, 18.82, "Reče lik koji je kupio novo auto iz fabrike.", "Сказал тот, кто купил новую машину прямо с завода.", "Says the guy who bought a brand new car from the factory."),
 L(25.98, 29.46, "Pa ja imam pare za gorivo da odem do Beograda, ali ti nemaš.", "У меня есть деньги на бензин, чтобы доехать до Белграда, а у тебя нет.", "Well, I have money for fuel to get to Belgrade, but you do not."),
 L(29.66, 31.66, "Što me napadaš, pa moram da uštedim malo?", "Чего ты на меня нападаешь, мне же надо немного сэкономить?", "Why are you attacking me, I have to save a bit, don't I?"),
 L(31.86, 33.62, "Pa da, štediš, brate, zato i imaš.", "Ну да, ты экономишь, брат, поэтому у тебя и есть.", "Yes, you save, man, that is why you have things."),
)

# Gagi — tajna koju nisi rekla drugarici
clip('7700649271883762964',
 L(0.0, 1.24, "Koliko dugo se družite?", "Как давно вы дружите?", "How long have you been friends?"),
 L(1.32, 1.9, "Pet meseci.", "Пять месяцев.", "Five months."),
 L(2.02, 3.3, "Jeste vi najbolje drugarice?", "Вы лучшие подруги?", "Are you best friends?"),
 L(3.54, 3.7, "Da.", "Да.", "Yes."),
 L(4.0, 6.32, "Reci mi najveću tajnu koju nisi rekla drugarici.", "Расскажи мне самую большую тайну, которую ты не говорила подруге.", "Tell me the biggest secret you have not told your friend."),
 L(6.94, 11.34, "Pa, dok si bila sa Markom, i kad si bila s Pavlom kod njega, on je meni pisao.", "Ну, пока ты была с Марко и когда ты была у Павла, он мне писал.", "Well, while you were with Marko, and when you were at Pavle's place, he was writing to me."),
 L(12.28, 13.76, "Ali bilo mi je jako glupo da ti kažem, izvini.", "Но мне было очень неловко тебе сказать, извини.", "But I felt really awkward telling you, sorry."),
 L(15.12, 17.0, "Pa ne znam, bilo mi je jako glupo, iskreno.", "Ну не знаю, мне было очень неловко, честно.", "I do not know, I felt really awkward, honestly."),
 L(18.22, 20.7, "Nije do mene, to je do tvog dečka.", "Дело не во мне, дело в твоём парне.", "It is not about me, it is about your boyfriend."),
 L(20.88, 23.16, "Ja sam pisala sa tvojim, baš si ispala dvolična.", "Я переписывалась с твоим, ты оказалась двуличной.", "I was texting yours, you turned out two-faced."),
 L(23.98, 26.1, "Pa to nije do mene, to je do njega što mi je pisao.", "Это не из-за меня, это из-за него, он мне писал.", "Well, that is not on me, it is on him for writing to me."),
 L(26.12, 30.12, "Ok, ok, rasturam veze, sad sam rasturio prijateljstvo.", "Ок, ок, я разбиваю пары, а теперь разрушил дружбу.", "Okay, okay, I break up couples, now I broke a friendship."),
 L(30.3, 31.8, "Lajkujte ovaj klip i zapratite me.", "Ставьте лайк этому клипу и подписывайтесь на меня.", "Like this clip and follow me."),
)

# Gagi — tajna koju nikad nisi rekao drugaru
clip('7701021845222460673',
 L(0.0, 1.04, "Koliko dugo se družite?", "Как давно вы дружите?", "How long have you been friends?"),
 L(1.12, 2.02, "Pa neki godinu dana.", "Ну, около года.", "Well, about a year."),
 L(2.12, 3.18, "Jeste vi najbolji drugari?", "Вы лучшие друзья?", "Are you best friends?"),
 L(3.3, 3.58, "Pa da.", "Ну да.", "Well, yes."),
 L(3.84, 6.02, "Reci mi tajnu koju nikad nisi rekao svom drugaru.", "Расскажи мне тайну, которую ты никогда не говорил своему другу.", "Tell me a secret you have never told your friend."),
 L(6.16, 7.38, "Pa ja nemam baš nijednu tajnu.", "У меня нет ни одной тайны.", "I really do not have a single secret."),
 L(7.5, 8.48, "Ništa ne kriješ od njega?", "Ты ничего от него не скрываешь?", "You hide nothing from him?"),
 L(8.54, 8.82, "Ja ne.", "Я нет.", "Not me."),
 L(9.02, 10.88, "A reci ti tajnu koju njemu nisi rekao.", "А теперь ты расскажи тайну, которую не говорил ему.", "Now you tell a secret you have not told him."),
 L(10.96, 13.22, "Pa pre nego što si bio u vezi s Marijom, ona je mene muvala.", "Ну, до того как ты стал встречаться с Марией, она клеила меня.", "Well, before you were with Marija, she was flirting with me."),
 L(13.98, 15.78, "Uu, pa što mi nisi rekao, ne smeta mi.", "Ух, а почему ты мне не сказал, мне не мешает.", "Whoa, why did you not tell me, I do not mind."),
 L(15.98, 17.76, "Mislim, nisam ja ništa, brate, ona je mene muvala.", "В смысле, я ничего не делал, брат, это она меня клеила.", "I mean, I did nothing, man, she was the one flirting."),
 L(17.84, 18.62, "Tebi ne smeta? Ne.", "Тебя это не напрягает? Нет.", "You do not mind? No."),
 L(18.78, 21.94, "To je bilo pre veze, sad su u vezi, nije imala nikog i to je to.", "Это было до отношений, теперь они вместе, у неё никого не было, вот и всё.", "That was before the relationship, now they are together, she had nobody and that is it."),
 L(22.56, 25.1, "Koliko dugo ste zajedno? Pa, ima jedno četiri meseca.", "Как давно вы вместе? Ну, где-то четыре месяца.", "How long have you been together? About four months."),
 L(25.24, 27.66, "Znači, vi ćete ostati najbolji drugari? Da. Da.", "Значит, вы останетесь лучшими друзьями? Да. Да.", "So you will stay best friends? Yes. Yes."),
 L(27.94, 30.12, "Konačno, da ja nisam rasturio barem nešto.", "Наконец-то хоть что-то я не разрушил.", "Finally, at least something I did not break up."),
 L(30.32, 31.74, "Lajkujte ovaj klip i zapratite me.", "Ставьте лайк этому клипу и подписывайтесь на меня.", "Like this clip and follow me."),
)

# Luka — crveno dugme
clip('7688673726778379541',
 L(0.0, 3.3, "Prvu osobu koja stisne crveno dugme čeka poseban izazov.", "Первого, кто нажмёт красную кнопку, ждёт особое испытание.", "A special challenge awaits the first person who presses the red button."),
 L(3.52, 6.14, "Vidjet ćemo da li će neko skupiti dovoljno hrabrosti.", "Посмотрим, наберётся ли у кого-нибудь достаточно смелости.", "We will see whether anyone gathers enough courage."),
 L(6.38, 9.36, "I dalje ništa. Ljudi su me i malo čudno gledali.", "По-прежнему ничего. Люди даже немного странно на меня смотрели.", "Still nothing. People were even looking at me a bit strangely."),
 L(9.7, 11.72, "Neće niko da pritisne i dalje. Ne znam što.", "Никто всё ещё не хочет нажимать. Не знаю почему.", "Still nobody wants to press it. I do not know why."),
 L(12.06, 14.16, "I konačno je neko odlučio da pritisne.", "И наконец кто-то решился нажать.", "And finally someone decided to press it."),
 L(16.44, 17.96, "Slušaj sad. E, si spremna? Da.", "Теперь слушай. Ты готова? Да.", "Listen now. Are you ready? Yes."),
 L(19.48, 20.3, "Ovo je čaša.", "Это стакан.", "This is a glass."),
 L(20.58, 26.6, "Ja sam malo žedan. Ako mi doneseš punu čašu vode za 2 minuta, osvajaš 100 evra.", "Мне немного хочется пить. Если за 2 минуты принесёшь мне полный стакан воды, выиграешь 100 евро.", "I am a bit thirsty. If you bring me a full glass of water in 2 minutes, you win 100 euros."),
 L(27.08, 28.88, "Može. Može. Kreće, srećno.", "Идёт. Идёт. Поехали, удачи.", "Deal. Deal. Go, good luck."),
 L(32.24, 32.78, "Čekamo.", "Ждём.", "We are waiting."),
 L(37.62, 39.26, "Izvinite, može puna čaša vode?", "Извините, можно полный стакан воды?", "Excuse me, can I have a full glass of water?"),
 L(46.42, 47.36, "Baš sam žedan.", "Очень хочется пить.", "I am really thirsty."),
 L(50.81, 51.57, "Već si donela!", "Ты уже принесла!", "You have already brought it!"),
 L(52.53, 53.47, "Tako brzo bila.", "Так быстро.", "That was so quick."),
 L(57.36, 59.94, "A bilo je brzo, imali smo sreće da je bila blizu kafića.", "И правда быстро, нам повезло, что она была рядом с кафе.", "It was quick, we were lucky she was near a café."),
)

# Luka — drva za bakija
clip('7713543344017673493',
 L(0.0, 1.9, "Šta god nacrtate, to vam kupimo.", "Что нарисуете, то мы вам и купим.", "Whatever you draw, we will buy it for you."),
 L(2.3, 3.16, "Može? Može.", "Идёт? Идёт.", "Deal? Deal."),
 L(4.64, 5.9, "Drvo? Da.", "Дерево? Да.", "A tree? Yes."),
 L(6.04, 7.34, "A šta ćemo da radimo s drvetom?", "А что мы будем делать с деревом?", "And what will we do with a tree?"),
 L(7.58, 8.88, "Za loženje. Za loženje?", "Для растопки. Для растопки?", "For heating. For heating?"),
 L(9.32, 10.32, "Dogovoreno, može? Može.", "Договорились, идёт? Идёт.", "Agreed, deal? Deal."),
 L(10.38, 11.94, "A vi živite sami ili? Sam.", "А вы живёте один? Один.", "Do you live alone? Alone."),
 L(12.12, 13.58, "Jeste imali neku kućnog ljubimca?", "У вас был какой-нибудь домашний питомец?", "Did you have a pet?"),
 L(15.3, 16.28, "Kako se zvao? Bruce Lee.", "Как его звали? Брюс Ли.", "What was it called? Bruce Lee."),
 L(21.92, 23.86, "Sve smo platili, idemo sad kući.", "Мы всё оплатили, теперь едем домой.", "We have paid for everything, now we go home."),
 L(24.28, 26.4, "Sačekamo njih. Koliko vi imate godina? 79.", "Подождём их. Сколько вам лет? 79.", "Let us wait for them. How old are you? 79."),
 L(26.4, 28.4, "Kako vas zovu? Baki, Baki.", "Как вас называют? Баки, Баки.", "What do people call you? Baki, Baki."),
 L(28.4, 31.84, "Zima je najgora, majko. Žena je bila živa, pa ona to uradi.", "Зима — самое тяжёлое. Пока жена была жива, это делала она.", "Winter is the worst. While my wife was alive, she did all that."),
 L(31.84, 35.78, "Koliko dugo ste bili u braku sa ženom? 40 i nešto godina.", "Сколько лет вы были женаты? Сорок с чем-то лет.", "How long were you married? Forty-something years."),
 L(38.18, 40.78, "Znači, ljubav sve spašava.", "Значит, любовь всё спасает.", "So love saves everything."),
 L(42.44, 44.46, "Ovo iza je ostalo? Do kraja zime? Da.", "Это сзади — остатки? До конца зимы? Да.", "Is this at the back what is left? Until the end of winter? Yes."),
 L(47.56, 48.5, "Biće topla zima.", "Будет тёплая зима.", "It will be a warm winter."),
 L(53.92, 55.96, "Au, kako drva! Prva liga!", "Ух ты, какие дрова! Высший класс!", "Wow, what firewood! First class!"),
 L(57.62, 58.8, "Ajde, mu, brate!", "Давай, брат!", "Come on, brother!"),
)

# BalkanBet — skraćenice
clip('7712445492554222869',
 L(0.0, 0.92, "Šta znači MUP?", "Что означает MUP?", "What does MUP stand for?"),
 L(1.16, 2.14, "Ministarstvo unutrašnjih poslova.", "Министерство внутренних дел.", "Ministry of Internal Affairs."),
 L(2.26, 3.42, "Bravo. Šta je BIA?", "Браво. Что такое BIA?", "Bravo. What is BIA?"),
 L(3.72, 5.86, "Bezbednosno-informativna agencija. Bravo.", "Агентство безопасности и информации. Браво.", "Security Information Agency. Bravo."),
 L(5.94, 8.9, "Šta je JMBG? Jedinstveni matični broj građana. Bravo.", "Что такое JMBG? Единый личный номер гражданина. Браво.", "What is JMBG? Unique citizen identification number. Bravo."),
 L(9.12, 11.68, "Ovo je malo teže sad. Šta je REM?", "Сейчас будет чуть сложнее. Что такое REM?", "This one is a bit harder now. What is REM?"),
 L(13.3, 15.96, "Ajmo, vratićemo se posle na REM, REM je mnogo težak.", "Давай, вернёмся к REM потом, REM очень сложный.", "Let us come back to REM later, REM is very hard."),
 L(17.08, 20.0, "Šta je EPS? Elektroprivreda Srbije. Bravo, bravo.", "Что такое EPS? Электроэнергетика Сербии. Браво, браво.", "What is EPS? Electric Power Industry of Serbia. Bravo, bravo."),
 L(20.1, 23.5, "Šta je PIO? Penzijsko i invalidsko osiguranje. Bravo.", "Что такое PIO? Пенсионное и инвалидное страхование. Браво.", "What is PIO? Pension and disability insurance. Bravo."),
 L(23.76, 25.68, "Šta je RTS? Radio-televizija Srbije.", "Что такое RTS? Радиотелевидение Сербии.", "What is RTS? Radio Television of Serbia."),
 L(25.88, 28.12, "Bravo. Šta je PDV? Porez na dodatu vrednost.", "Браво. Что такое PDV? Налог на добавленную стоимость.", "Bravo. What is PDV? Value added tax."),
 L(28.3, 32.42, "Bravo. Šta je RFZO? Republički fond za zdravstveno osiguranje.", "Браво. Что такое RFZO? Республиканский фонд медицинского страхования.", "Bravo. What is RFZO? The Republic Health Insurance Fund."),
 L(32.5, 34.5, "Bravo, bravo. Znači, ostalo nam je samo REM.", "Браво, браво. Значит, остался только REM.", "Bravo, bravo. So only REM is left."),
 L(45.08, 46.3, "Regulatorno telo za e... pa, za emitovanje.", "Регулирующий орган по э... ну, по вещанию.", "Regulatory body for e... well, for broadcasting."),
 L(46.52, 48.42, "Nije za emitovanje, ali si negde blizu.", "Не по вещанию, но ты где-то близко.", "Not for broadcasting, but you are close."),
 L(51.76, 52.94, "Za elektronske medije.", "По электронным СМИ.", "For electronic media."),
 L(53.58, 56.2, "Bravo, bravo. Bilo je dovoljno blizu.", "Браво, браво. Было достаточно близко.", "Bravo, bravo. That was close enough."),
 L(56.78, 60.04, "Ali možemo da damo 50 evra za ovo. Stvarno? Da, da.", "Но за это мы можем дать 50 евро. Правда? Да, да.", "But we can give 50 euros for this. Really? Yes, yes."),
 L(61.14, 62.14, "6000 dinara. To je to.", "6000 динаров. Вот и всё.", "6000 dinars. That is it."),
 L(62.56, 66.04, "Pogodila si skoro sve. Ovo je bilo uz moju malu pomoć i uz njegovu pomoć.", "Ты угадала почти всё. Это было с моей маленькой помощью и с его помощью.", "You guessed almost everything. This was with a little help from me and from him."),
 L(69.94, 71.86, "Ljudi, lajkujte video i zapratite profil.", "Ребята, ставьте лайк видео и подписывайтесь на профиль.", "Folks, like the video and follow the profile."),
)

# BalkanBet — kviz znanja
clip('7703953710753402133',
 L(0.0, 1.36, "Glavni grad Egipta? Kairo.", "Столица Египта? Каир.", "The capital of Egypt? Cairo."),
 L(1.92, 3.98, "Brže, brže, ok, 1:0 za njega.", "Быстрее, быстрее, ладно, 1:0 в его пользу.", "Faster, faster, okay, 1-0 to him."),
 L(4.92, 6.38, "Insekt koji pije krv? Komarac.", "Насекомое, которое пьёт кровь? Комар.", "An insect that drinks blood? A mosquito."),
 L(6.7, 7.68, "On je brži, 2:0.", "Он быстрее, 2:0.", "He is faster, 2-0."),
 L(7.8, 8.74, "Naša najpoznatija planina?", "Наша самая известная гора?", "Our most famous mountain?"),
 L(11.6, 13.0, "Znači, nije Zlatibor, nego...", "Значит, не Златибор, а...", "So it is not Zlatibor, but..."),
 L(13.98, 16.08, "Nismo iz Srbije. A odakle ste? Iz Bosne.", "Мы не из Сербии. А откуда вы? Из Боснии.", "We are not from Serbia. Where are you from? Bosnia."),
 L(16.46, 21.42, "A, vi ste iz Bosne, ok. Ljudi iz Srbije uglavnom idu na Jahorinu ili...", "А, вы из Боснии, ладно. Люди из Сербии в основном ездят на Яхорину или...", "Oh, you are from Bosnia, okay. People from Serbia mostly go to Jahorina or..."),
 L(21.42, 23.06, "Kopaonik! Bravo, 2:1.", "Копаоник! Браво, 2:1.", "Kopaonik! Bravo, 2-1."),
 L(31.1, 35.72, "Veliki muzički instrument? Kontrabas. Nije. Klavir. Bravo, bravo.", "Большой музыкальный инструмент? Контрабас. Нет. Фортепиано. Браво, браво.", "A big musical instrument? Double bass. No. Piano. Bravo, bravo."),
 L(36.58, 39.12, "Voće sa dlakavom korom? Kivi. Bravo.", "Фрукт с волосатой кожурой? Киви. Браво.", "A fruit with hairy skin? Kiwi. Bravo."),
 L(39.44, 42.5, "Najveća životinja na planeti? Kit. Bravo, brzo si.", "Самое большое животное на планете? Кит. Браво, ты быстрый.", "The biggest animal on the planet? A whale. Bravo, you are quick."),
 L(42.6, 46.08, "Da li znaš biljku od koje se prave kokice? Kukuruz. Okej.", "Знаешь растение, из которого делают попкорн? Кукуруза. Ок.", "Do you know the plant popcorn is made from? Corn. Okay."),
 L(46.24, 47.74, "Najviša planina i vrh u Africi?", "Самая высокая гора и вершина в Африке?", "The highest mountain and peak in Africa?"),
 L(53.1, 56.58, "Doktor, doktor. Bravo, bravo, bravo. Svaka čast. Svaka čast i tebi.", "Доктор, доктор. Браво, браво, браво. Молодец. И ты молодец.", "Doctor, doctor. Bravo, bravo, bravo. Well done. Well done to you too."),
 L(60.0, 61.3, "Lajkujte video i zapratite profil.", "Ставьте лайк видео и подписывайтесь на профиль.", "Like the video and follow the profile."),
)

# Aveilora — na selu
clip('7702511884808867080',
 L(0.0, 8.26, "I danas idemo na moje selo na koje nisam otišla toliko dugo da me je sramota da izađem babi na oči, ali i za to možemo da okrivimo odlazak u Ameriku.", "И сегодня мы едем в мою деревню, где я так долго не была, что мне стыдно показаться бабушке на глаза, но и в этом можно обвинить отъезд в Америку.", "Today we are going to my village, where I have not been for so long that I am ashamed to face my grandma, but we can blame that too on going to America."),
 L(8.36, 16.84, "Prošli put kada sam bila na selu padala je kiša i toliko mi je drago da je sada sunčano i lijepo vreme, a još su mi lepše ove krave koje me svaki put dočekaju.", "В прошлый раз, когда я была в деревне, шёл дождь, и я так рада, что сейчас солнечно и хорошая погода, а ещё приятнее эти коровы, которые каждый раз меня встречают.", "Last time I was in the village it was raining, and I am so glad it is sunny and nice now, and even nicer are these cows that greet me every time."),
 L(16.92, 28.12, "I prvo sam naravno otišla kod babe i ona mi se toliko obradovala, tu smo malo sedele i pričale i baš mi je drago da je vidim, čak mi je rekla i da sam se prolepšala, a moja baba ne deli komplimente tek tako.", "Сначала я, конечно, пошла к бабушке, она так мне обрадовалась, мы немного посидели и поболтали, и я очень рада её видеть, она даже сказала, что я похорошела, а моя бабушка комплименты просто так не раздаёт.", "First of course I went to grandma, she was so happy to see me, we sat and chatted a bit, and I am so glad to see her, she even said I had become prettier, and my grandma does not hand out compliments just like that."),
 L(28.12, 35.24, "Nakon toga sam izašla napolje čisto malo da se prošetam i uhvatim zalazak sunca i vidite kako mi je lep pogled iza kuće.", "Потом я вышла на улицу просто немного прогуляться и поймать закат, посмотрите, какой красивый вид за домом.", "After that I went outside just to take a little walk and catch the sunset, and see how nice the view behind the house is."),
 L(35.36, 38.6, "Nije da se hvalim, ali dobro, ajde, malo se hvalim.", "Не то чтобы я хвастаюсь, но ладно, чуть-чуть хвастаюсь.", "Not that I am bragging, but fine, I am bragging a bit."),
 L(38.68, 43.2, "I dok sam ovde stajala i uživala u pogledu, u daljini sam čula krave, pa sam otišla do štale,", "И пока я тут стояла и наслаждалась видом, вдалеке услышала коров и пошла к хлеву,", "While I stood here enjoying the view, I heard cows in the distance, so I went to the barn,"),
 L(43.42, 50.72, "ali kako me ne poznaju, samo sam ih uplašila, tako da sam mogla da ih gledam iz daljine, i tako gledam ja nju, gleda ona mene i začarani krug.", "но поскольку они меня не знают, я только напугала их, так что смотрела издалека: я смотрю на неё, она на меня — замкнутый круг.", "but as they do not know me, I only scared them, so I could watch them from a distance: I look at her, she looks at me, a vicious circle."),
 L(50.8, 58.46, "Ali pošto nisam mogla da ih mazim, a želela sam da iskoristim ostatak dana, našla sam neku staru izduvanu loptu", "Но раз погладить их было нельзя, а хотелось использовать остаток дня, я нашла старый сдутый мяч", "But since I could not pet them and wanted to make the most of the day, I found an old deflated ball"),
 L(58.46, 62.34, "i kada nije završila ni na krovu ni na drvetu, znate da sam dobra u dobacivanju.", "и раз он не оказался ни на крыше, ни на дереве, знайте: я хорошо бросаю.", "and since it ended up neither on the roof nor in a tree, you know I am good at throwing."),
 L(62.34, 72.3, "A posle igre sam još stigla i da odem do moje kuće po neke zimske stvari, i ono što mi nisu rekli je da su letos krečili kuću i moju omiljenu prepariranu divlju svinju su skinuli sa zida.", "А после игры я ещё успела зайти домой за зимними вещами, и мне не сказали, что летом дом белили и сняли со стены моё любимое чучело кабана.", "After the game I also managed to stop by my house for winter things, and what they had not told me is that they painted the house this summer and took my favourite stuffed wild boar off the wall."),
 L(72.54, 76.12, "Njihova sreća pa su sve kljove bile tu.", "Им повезло, что все клыки на месте.", "Lucky for them all the tusks were there."),
 L(76.12, 81.14, "A za kraj posete sam se pozdravila sa mojom kućom i babom, jer se sljedeći put vidimo tek za Božić.", "А в конце визита я попрощалась с домом и бабушкой, потому что в следующий раз увидимся только на Рождество.", "At the end of the visit I said goodbye to the house and grandma, because next time we meet is only at Christmas."),
)

# Aveilora — Dan zahvalnosti u Novom Sadu
clip('7713290955125706002',
 L(0.0, 5.28, "I danas idemo na Thanksgiving žurku, ali ipak malo drugačiju, pošto je ovaj put slavimo u Srbiji.", "Сегодня мы идём на вечеринку ко Дню благодарения, но немного другую, ведь в этот раз отмечаем в Сербии.", "Today we are going to a Thanksgiving party, but a slightly different one, because this time we celebrate in Serbia."),
 L(5.34, 10.7, "A nered u mom stanu zanemarite, jer sam sve ispomerala za ovu slatkicu koju smo juče spasili sa ulice.", "А беспорядок у меня в квартире не замечайте: я всё передвинула ради этой милашки, которую мы вчера спасли с улицы.", "Never mind the mess in my flat, I moved everything for this sweetie we rescued from the street yesterday."),
 L(10.8, 20.34, "Za sve koji ne znaju, Thanksgiving je američki praznik posvećen zahvalnosti, ali pošto nismo u Americi, nego u Novom Sadu, jedino ima smisla da ovo slavi Work and Travel agencija.", "Для тех, кто не знает: День благодарения — американский праздник благодарности, но раз мы не в Америке, а в Нови-Саде, логично, что отмечает его агентство Work and Travel.", "For those who do not know, Thanksgiving is an American holiday of gratitude, but since we are not in America but in Novi Sad, it only makes sense that a Work and Travel agency celebrates it."),
 L(20.34, 31.2, "Kada sam došla sve je bilo tako lepo i estetično postavljeno, a na ulazu se nalazila tegla sa parama i mi smo trebali da pogodimo koliko para se nalazi u tegli i ko bude najbliži osvoji 100 dolara.", "Когда я пришла, всё было так красиво и эстетично накрыто, а у входа стояла банка с деньгами, и мы должны были угадать, сколько в ней, а кто ближе всех — выиграет 100 долларов.", "When I arrived everything was set up so beautifully, and at the entrance there was a jar of money, and we had to guess how much was in it, and whoever came closest won 100 dollars."),
 L(31.3, 36.38, "Ja ću vam ovde snimiti teglu pa i vi pokušajte da pogodite u komentarima, a rezultat ću vam reći na kraju.", "Я сниму вам банку, а вы попробуйте угадать в комментариях, а результат скажу в конце.", "I will film the jar so you can try to guess in the comments, and I will tell you the result at the end."),
 L(36.46, 45.04, "Nakon toga je bio organizovan jedan kviz da se malo družimo i mene su pitali da ga vodim, ja se nadam da sam se dobro snašla, a pobednička grupa je osvojila flašu viskija.", "Потом устроили квиз, чтобы пообщаться, и меня попросили его вести, надеюсь, я справилась, а команда-победитель получила бутылку виски.", "Then there was a quiz so we could mingle, and I was asked to host it, I hope I did well, and the winning team got a bottle of whisky."),
 L(45.04, 55.68, "Iako je glavno obilježje Thanksgivinga pečena ćurka, kada su je izneli, ja sam se toliko iznenadila jer nisam mislila da će stvarno ispeći ćurku, ali ogroman respekt za ekipu iz agencije.", "Хотя главный символ Дня благодарения — запечённая индейка, когда её вынесли, я так удивилась, не думала, что они правда её запекут, огромный респект ребятам из агентства.", "Although the roast turkey is the main symbol of Thanksgiving, when they brought it out I was so surprised, I did not think they would really roast a turkey, huge respect to the agency team."),
 L(55.72, 64.74, "A za sve koji se još uvek pitaju koliko je para u tegli, e pa tačna suma je 3342 dolara, a ako ste puno omašili ne brinite, jer sam ja rekla 5000.", "А для тех, кто всё ещё гадает, сколько денег в банке: точная сумма 3342 доллара, и если вы сильно промахнулись, не переживайте, я сказала 5000.", "And for those still wondering how much money is in the jar, the exact sum is 3342 dollars, and if you were way off, do not worry, I said 5000."),
 L(64.74, 79.34, "A pošto ipak slavimo dan zahvalnosti, za kraj želim da kažem da sam zahvalna na zdravlju mojih najbližih i mom, na svojoj divnoj porodici i iskrenim prijateljima i, za kraj, na svim prilikama koje su mi se pružile i koje će mi se u budućnosti pružiti.", "А раз мы отмечаем День благодарения, в конце хочу сказать, что благодарна за здоровье моих близких и своё, за чудесную семью и искренних друзей и, наконец, за все возможности, которые мне выпадали и выпадут в будущем.", "Since we are celebrating Thanksgiving after all, I want to say I am grateful for the health of those close to me and my own, for my wonderful family and sincere friends, and finally for all the opportunities I have had and will have."),
)
