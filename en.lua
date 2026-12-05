--VERSION 4.4 (FINAL) --
--POLISH--

local TowerData = require(game.ReplicatedFirst:WaitForChild('DataModules'):WaitForChild('TowerData'))
local SpellData = require(game.ReplicatedFirst.DataModules:WaitForChild('SpellData'))
local RankData = require(game.ReplicatedFirst.DataModules:WaitForChild('RankData'))

local module = {}

module.gui = {}

module.gui.basic = {

	["default"] = "DOMYŚLNE",
	["validate"] = "POTWIERDŹ",
	["leftgame"] = "[gracz opuścił grę]",

}

module.gui.switcher = {

	["join"] = "DOŁĄCZ",
	["friends"] = "PRZYJACIELE",
	["refresh"] = "odświeżanie",
	["fail"] = "NIE UDAŁO SIĘ ODŻWIEŻYĆ!",

	--NEW
	["refreshbutton"] = "ODŚWIEŻ",
	["failed"] = "Teleportacja nieudana!",
	["classic"] = "Zwykła Wieża",
	["pro"] = "Zaawansowana Wieża",
	["custom"] = "Dostosowana Wieża",
	["basic"] = "Podstawowa Wieża",
	["infinite"] = "Niekończąca się Wieża",
	--END NEW

}

module.gui.serversettings = {

	["Drones"] = "USTAWIENIA DRONÓW",
	["DronesReadOnly"] = "USTAWIENIA DRONÓW (tylko do odczytu)",
	["DroneEnabled"] = "Drony włączone",
	["DroneFix"] = "Drony naprawiają schody",
	["DroneRemove"] = "Drony usuwają klątwy",
	["DroneUnCurse"] = "Drony naprawiają przeklęte schody",
	["DroneMove"] = "Drony przesuwają schody w trybie domyślnym",
	["DroneSpin"] = "Drony zawracają schody w trybie domyślnym",
	["DroneSpeed"] = "Prędkość dronów (poziomy na sekundę)",
	["DroneDelay"] = "Długość rzucania zaklęć przed drony (sekundy)",
	["DroneMax"] = "Maksymalna ilość schodów (drony będą wyłącznie niszczyć powyżej tego limitu)",
	["DroneMin"] = "Minimalna ilość schodów (drony będą wyłącznie tworzyć poniżej tego limitu)",
	["DroneBlock"] = "Szansa na klątwę w każdym pustym przedziale (w procentach)",
	["DroneCurse"] = "Szansa na nowe przeklęte schody lub zamianę normalnych na przeklęte (w procentach)",

	["Tower"] = "USTAWIENIA WIEŻY",
	["TowerReadOnly"] = "USTAWIENIA WIEŻY (tylko do odczytu)",
	["InfMode"] = "Tryb nieskończony (nie można zmieniać podczas wyścigu i regeneracji)",
	["CasualPlayers"] = "Zwykli gracze mogą rzucać czary",
	["Regeneration"] = "Automatyczna regeneracja wieży po Czystce Wicked (nie zadziała w trybie nieskończonym)",
	["EvenLevels"] = "Parzyste poziomy ograniczone",
	["OrbMoves"] = "Kula końcowa sama zmienia pozycję",
	["InfRegeneration"] = "Automatyczna regeneracja wieży po wyścigu w nieskończonym trybie, po zmianie poziomów i po uruchomieniu serwera",
	["TowerSize"] = "Rozmiary Wieży (opcja bardzo eksperymentalna)",
	["RaceDuration"] = "Maksymalny czas wyścigu (nie zmieni czasu aktualnego wyścigu)",
	["InfStart"] = "Początkowy czas rundy nieskończonej wieży (podniesienia o 2 poziomy) (sekundy)",
	["InfReduction"] = "Redukcja czasu rundy nieskończonej wieży (każda runda jest krótsza o) (sekundy)",
	["InfMin"] = "Minimalny czas rundy nieskończonej wieży (sekundy)",
	["CooldownTime"] = "Czas pauzy na wydarzenia (sekundy)",

}


module.gui.shop = {


	["architect"] = "Ta przepustka pozwala na używanie klasy Architect bez okularów VR",
	["chameleon"] = "Chameleon może zmieniać klasę podczas wspinaczki.",
	["spectre"] = "Spectre jest klasą bazującą na teleportacjach, polecaną do gry solowej",
	["mana"] = "Rozszerz pojemność Many o 10 punktów",

	["3tokens"] = "Odblokuj 1 zaklęcie lub rzuć maksymalnie do 3 specjalnych zaklęć",
	["30tokens"] = "Odblokuj 10 zaklęć lub rzuć maksymalnie do 30 specjalnych zaklęć",
	["300tokens"] = "Odblokuj wszystkie zaklęcia i miej nadal 93 żetony w zapasie",

	["3TOKENS"] = "3 Multi Żetony (R$%d)",
	["30TOKENS"] = "30 Multi Żetonów (R$%d)",
	["300TOKENS"] = "300 Multi Żetonów (R$%d)",

	["ARCHITECT"] = "Przepustka Architect (R$%d)",
	["SPECTRE"] = "Przepustka Spectre (R$%d)",
	["MANA"] = "Przepustka podwójny zasobnik many (R$%d)",
	["CHAMELEON"] = "Przepustka Chameleon (R$%d)",

}


module.gui.nospellsbar = {

	["nocasual"] = "TYLKO GRACZE W WYŚCIGU MOGĄ RZUCAĆ ZAKLĘCIA",
	["possessed"] = "GRACZ ZAKLĘTY! (Znajdź mana aby się wyzwolić)",
	["permanent"] = "GRACZ ZAKLĘTY! (tryb stały)",
	["cancelled"] = "ANULOWANO...", --timed spell cancelled

}

--NEW
module.gui.stats = {

	["badges"] = "TWOJE ODZNAKI",
	["climbs"] = "TWOJE WEJŚCIA",
	["total"] = "WSZYSTKIE WEJŚCIA/WYGRANIA",
	["best"] = "NAJLEPSZY CZAS OGÓLNY",
	["norecord"] = "[brak danych]",

	["2124486274"] = "Oszukaj właściciela",
	["1803533030753957"] = "Czarna Dziura",
	["2124480173"] = "Zdrada",
	["2124480172"] = "Żart",
	["2124637294"] = "Podróż",
	["2124517579"] = "Ustawka",
	["4464785885277417"] = "Zakręcenie",
	["2124480174"] = "Porządek",
	["2124637293"] = "Połączenie",
	["2124517578"] = "Włam",
	["707445818894757"] = "Spirala",
	["2124480171"] = "Duma",
	["1407551481032773"] = "Odbicie",
	["2124637295"] = "Klątwa",
	["1885715582646280"] = "Zwój",
	["2124480175"] = "Logika",
	["2124826874"] = "Pełne Koło",
	["2124529966"] = "Nic Niczego",
	["2124826880"] = "Los Possessed",
	["3731010929572663"] = "Sen Hypnotised",
	["840574993122888"] = "Reflected Perspektywa",
	["2124913225"] = "Projekt Architect",
	["2124702954"] = "Zainstalowano Rootkita",
	["2124702945"] = "Zniszcz wszystko",
	["2124702946"] = "Porządek przywrócony",
	["128721686760593"] = "Zakręcona, zakręcona...",
	["2124702952"] = "To ja pojadę windą",
	["3121101516427751"] = "Splątanie",
	["2124702942"] = "Nie pozostawiamy noobów w tyle",
	["2124702950"] = "Potwierdzono Illuminantów",
	["2124702951"] = "Moje, moje, WSZYSTKO MOJE!",
	["1165646024608180"] = "Jesteśmy jednością",
	["2303731210592278"] = "Powstań, powstań, POWSTAŃ!!!",
	["2124702949"] = "Ekskomunika",
	["2124702943"] = "Życie to żart",
	["2124702948"] = "Zaklęcia są przereklamowane",
	["2124826876"] = "Idealne Koło",
	["2124645341"] = "Tajna Odznaka",
	["2126893403"] = "Super Tajna Odznaka",
	["2126893411"] = "Mega Tajna Odznaka",

}


module.gui.questions = {

	["cancel"] = "Czy chcesz anulować to czasowe zaklęcie? Nie odzyskasz żetonów.",
	["tutorial"]= "Czy chcesz zagrać w samouczek?",
	["skip"] = "Czy chcesz pominąć samouczek?",
	["reshuffle"] = "Czy chcesz, aby schody się wzajemnie unicestwiały?",
	["tonormal"] = "Klasa %s nie jest dostępna w Podstawowej Wieży. Czy chcesz się przenieść do Zwykłej Wieży?",
	["raceconfirm"] = "Czy na pewno chcesz dołączyć do wyścigu? Zostaniesz przeniesiony(a) na spód wieży.",
	["reset"] = "Czy chcesz skasować Twój %s rekord w %s?", --1st %s is alignment, 2nd is tower

	--new
	["gift"] = "Czy chcesz podarować przepustkę %s innemu graczowi?",
	["choose"] = "Wybierz gracza, który otrzyma przepustkę %s.", 
	["confirm"] = "Czy chcesz podarować przepuskę %s dla %s?", --second %s is the chosen player
	["received"] = "Otrzymałeś(aś) przepustkę %s, od gracza %s!",

	["notenough"] = "Musisz ukończyć przynajmniej %d wejść, aby móc się przenosić do innych wież.",

	["architect"] = "Architect",
	["mana"] = "+10 Zasobnika Many",
	["spectre"] = "Spectre",
	["chameleon"] = "Chameleon",

	--end new
	--new
	["race"] = "Dołączyć do wyścigu?",
	["racein"] = "Wyścig za:",
	["go"] = "RUSZAJCIE!",
	["raceoff"] = "Wyścig anulowany",
	--end new
}
--END NEW



module.gui.codes = {

	["title"] = "WPROWADŹ KOD",
	["body"] = "Wprowadź swój kod tutaj:",
	["prompt"] = "(kod)",
	["button"] = "POTWIERDŹ",

}


module.gui.jukebox = {

	["title"] = "POZYTYWKA",

	["master"] = "GŁÓWNA GŁOŚNOŚĆ",
	["default"] = "(używa głównej głośności)",
	["climb"] = "MUZYKA WSPINACZKI",
	["endgame"] = "MUZYKA KOŃCOWA",
	["failed"] = "[nieudane pobranie]",
	["off"] = "WYCISZONO",

}

module.gui.results = {

	["title"] = "WYNIKI WYŚCIGU",

	["place"] = "MIEJSCE",
	["name"] = "KSYWA",
	["level"] = "NAJWYŻSZY POZIOM",
	["time"] = "CZAS",
	["rank"] = "RANGA",
	["not"] = "N/D",
	[1] = "ZWYCIĘZCA",
	[2] = "Drugie",
	[3] = "Trzecie",
	[4] = "Czwarte",
	[5] = "Piąte",
	[6] = "Szóste",
	[7] = "Siódme",
	[8] = "Ósme",
	[9] = "Dziewiąte",
	[10] = "Dziesiąte",
	[11] = "Jedenaste",
	[12] = "Dwunaste",

}


--NEW 

module.gui.menu = {

	["Codes"] = "Kody",
	["Feedback"] = "Wyślij opinię",
	["Language"] = "Zmień język",
	["Music"] = "Pozytywka",
	["RaceResults"] = "Wyniki ostatniego wyścigu",
	["ServerSettings"] = "Ustawienia Wieży (Dostosowana Wieża)",
	["Settings"] = "Ustawienia gry",
	["Shop"] = "Kup przepustki i żetony",
	["Spectate"] = "Śledź innych graczy",
	["Stats"] = "Twoje odznaki i osiągnięcia",
	["SwitchServer"] = "Zmień wieżę",
	["Tokens"] = "Twoje żetony",
	["Tutorial"] = "Zagraj w samouczek",

}

module.spells = {}

--SPELL NAMES

local CommonSpellNames = {
	["rigevent"] = "%s Ustawka",
	["mode"] = "Tryb dronów: %s",
	["refill"] = "Przeładowanie many (%s)",
	["union"] = "Unia z duchem (%s)",
}

module.spells.names = {

	--PATRON
	["summon"] = "Stwórz",
	["restore"] = "Przywołaj Kulę", 
	["split"] = "Odbuduj odwrotnie",
	["shrinkabove"] = "Skurcz Powyższe",
	["link"] = "Stwórz Most",
	["portal"] = "Stwórz Portal",

	["summoner"] = "Tworzyciel",
	["patronevent"] = "Wypełnienie",
	["patronaltevent"] = "Skurczanie",


	--JOKER 
	["flip"] = "Wywróć",
	["flipabove"] = "Wywróć Powyższe",
	["fake"] = "Stwórz Oszukane",
	["invisible"] = "Stwórz Niewidzialne",
	["disco"] = "Dyskoteka",
	["trap"] = "Pułapka",

	["flipper"] = "Wywracacz",
	["jokerevent"] = "Zanikanie",
	["jokeraltevent"] = "Wywracanie",

	--WICKED
	["destroy"] = "Zniszcz",
	["destroyabove"] = "Zniszcz Powyższe",
	["bend"] = "Zegnij do Góry",
	["damage"] = "Uszkodź Powyższe",
	["flatten"] = "Zegnij Preciwległe w Dół",
	["wall"] = "Ściana i Most" ,

	["bender"] = "Zginacz",
	["wickedevent"] = "Niszczenie",
	["wickedaltevent"] = "Czystka",

	--KEEPER
	["move"] = "Przesuń",
	["rotate"] = "Przekręć",
	["moveup"] = "Przesuń do Góry",
	["movedown"] = "Napraw",
	["moverandom"] = "Losowe Przesunięcie Powyższych",
	["rig"] = "Losowe Przesunięcie",

	["ascension"] = "Wzniesienie",
	["keeperevent"] = "Przetasowanie",
	["keeperaltevent"] = "Naprawa",

	--SPECTRE
	["phantom"] = "Stwórz Tymczasowe",
	["ghost"] = "Sublimacja Powyżej",
	["shadow"] = "Sublimacja",
	["horizontal"] = "Poziomy Teleport",
	["random"] = "Losowy Teleport",
	["vertical"] = "Pionowy Teleport",

	["traveller"] = "Lśnienie",
	["spectreevent"] = "Duchowe Przetasowanie",
	["spectrealtevent"] = "Sublimowanie",

	--HACKER
	["dash"] = "Przeskocz",
	["blink"] = "Przeniknij",
	["swap"] = "Zamiana",
	["slide"] = "Schody Ruchome",
	["slideup"] = "Przywołanie Przeciwległych",
	["glitch"] = "Usterka",

	["hack"] = "Przyspieszacz",
	["hackerevent"] = "Eskalacja",
	["hackeraltevent"] = "Włamanie",

	--THIEF
	["steal"] = "Ukradnij",
	["stealabove"] = "Ukradnij Powyżej",
	["place"] = "Umiejscowij",
	["uppass"] = "Umiejscowij Spiralne",
	["sidepass"] = "Umiejscowij Obejście",
	["drop"] = "Porzuć",

	["heist"] = "Przekręt",
	["thiefevent"] = "Płaska Kraina",
	["thiefaltevent"] = "Wielkie Obejście",

	--ARCHON
	["splitside"] = "Poziome Wrota",
	["splitrotate"] = "Skręcone Wrota",
	["splitup"] = "Wrota do Góry",
	["splitrandom"] = "Losowe Wrota",
	["cancelsplit"] = "Usuń Wrota",
	["splitforward"] = "Wrota Platform",

	["splitter"] = "Mania Wrót",
	["archonevent"] = "Połączenie poziome",
	["archonaltevent"] = "Połączenie pionowe",

	--DRIFTER
	["indrift"] = "Serfuj",
	["updrift"] = "Winda",
	["diagdrift"] = "Stwórz Dryf Platformy",
	["spin"] = "Obróć",
	["outdrift"] = "Losowo Dryfuj Schody",
	["driftabove"] = "Podnieś Powyżej",

	["riser"] = "Uniesienie",
	["drifterevent"] = "Dryfowanie",
	["drifteraltevent"] = "Podnoszenie",

	--HERETIC
	["createcursed"] = "Wywołaj",
	["curse"] = "Przeklnij/Usuń przekleństwo",
	["curseabove"] = "Przeklnij/Usuń Przeklnięcie Powyżej",
	["curseinter"] = "Mroczny Skok",
	["autodown"] = "Schizma w Górę",
	["autoup"] = "Schizma w Dół",

	["malediction"] = "Wywoływacz",
	["hereticevent"] = "Wielka Schizma",
	["hereticaltevent"] = "Zaklinanie",


	--SPLICER
	["twistup"] = "Połącz do Góry",
	["twistside"] = "Połącz Poziomo",
	["twistrotate"] = "Połącz ze Skętem",
	["canceltwist"] = "Odzyskaj Połączone",
	["split2"] = "Podziel",
	["splitalt"] = "Podziel do przodu",

	["twister"] = "Tornado",
	["splicerevent"] = "Przeplatanie",
	["spliceraltevent"] = "Przepoławianie",

	--NECROMANCER
	["createdual"] = "Stwórz Podwójne",
	["copyplatform"] = "Skopiuj Platformę ducha",
	["soulbridge"] = "Stwórz Most",
	["undeadabove"] = "Usuń duszę powyżej",
	["revival"] = "Punkt Przywracania",
	["regen"] = "Odzyskaj Manę",

	["duality"] = "Dwoistość",
	["necromancerevent"] = "Wskrzeszenie",
	["necromanceraltevent"] = "Żniwa Dusz",

	--REAVER
	["createmirrored"] = "Stórz z Wierciadłem",
	["bigmirror"] = "Wielkie Lustro",
	["smallmirror"] = "Małe Lustro",
	["outermirror"] = "Zwierciadło na Obrzeżu",
	["merge"] = "Połączenie z Duchem",
	["oneway"] = "Lustrzane Powyżej",

	["reflection"] = "Odbicie",
	["reaverevent"] = "Rozdwojenie",
	["reaveraltevent"] = "Witryfikacja",

	--GREMLIN
	["tram"] = "Stwórz Tramwajowe",
	["screwdown"] = "Szalone Schody",
	["screwup"] = "Szalone Schody Powyżej",
	["revolve"] = "Zakręcone Schody",
	["trapstairs"] = "Schody—Pułapka",
	["spinplatform"] = "Zakręcona platforma",

	["tramway"] = "Zajezdnia Tramwajowa",
	["gremlinevent"] = "Zakręcona Rewolucja",
	["gremlinaltevent"] = "Paraliż komunikacyjny",

	--CHAMELEON
	["cork"] = "Korkociąg",
	["warp"] = "Warp Stairs",
	["chamdown"] = "Przesuń w Dół",
	["chamdraw"] = "Zwodzone",
	["chamdrawabove"] = "Zwodzone Powyżej",
	["oneways"] = "Jednokierunkowe",

	--NEW

	["mugglereg"] = "Schody się odnawiają",
	["mugglecd"] = "Pauza na zdarzenia",
	["share"] = "Podziel się Maną (potrzeba minimum 2 Many)",

	--ARCHITECT
	["archpatron"] = "Stwórz albo Skurcz",
	["archarchon"] = "Wrota",
	["archthief"] = "Ukradnij albo Umiejscowij",
	["archnecro"] = "Podwójne albo Bezduszne",
	["archhacker"] = "Ruchome albo Przywołane",
	["archkeeper"] = "Przesuń albo Przekręć",
	["archsplicer"] = "Połącz albo Podziel",
	["archwicked"] = "Zniszcz albo Ściana",
	["archgremlin"] = "Zakręć",
	["archjoker"] = "Wywróć albo Oszukane",
	["archdrifter"] = "Unieś albo Dryf",
	["archspectre"] = "Sublimacja albo Tymczasowe",
	["archreaver"] = "Zwierciadlane albo jednokierunkowe",
	["archheretic"] = "Przeklnij",

	--END NEW

}

-- common description stuff
local union = "To jest czasowe zaklęcie Unii z Duchem. Podczas działania tego zaklęcia, możesz przenikać przez blokujące schody, a także chodzić po wszystkich specjalnych schodach. Będziesz również odporny(a) na specjalne efekty, a Ustawki nie będą się aktywować. W trybie Unii nie można używać innych zaklęć."
local overload = "To jest zaklęcie przeładowania Many. Dostaniesz 1 punkt Many co 6 sekund (maksymalnie 10). Jeśli masz już maksymalną ilość Many, bonus zostanie stracony. Możesz mieć tylko jedno przeładowanie aktywne."
local timed = "To zaklęcie jest czasowe. "  -- do not remove space
local rig = "To jest zaklęcie Ustawki. Wszystkie normalne schody, jedne po drugich dostaną Ustawkę " -- do not remove space
local event = "To jest zaklęcie Zdarzeniowe. Wszystkie normalne schody zostaną zaklęte zaklęciem " -- do not remove space
local fill = "To jest zaklęcie Wypełniające. Utworzy schody w każdym wolnym przedziale w losowym kierunku. " -- do not remove spaces
local mode = "To jest zaklęcie Dronów. Zamieni tryb Dronów na %s. W tym trybie Drony będą zaklinać normalne schody zaklęciami %s lub %s. Specjalne schody będą naprawiane. Jeśli schodów będzie za mało lub za dużo, Drony zignorują tryb i będą tworzyć lub niszczyć schody."
local timedExtra = " Podnieś rangę do %s, aby zwiększyć czas do 90 sekund. Użycie tego zaklęcia spowoduje również odzyskanie Many dla wszystkich graczy %s, którzy mają przynajmniej rangę %s." -- do not remove leading space

module.spells.descriptions = {

	--PATRON
	["summon"] = "To zaklęcie stworzy schody w wybranym kierunku. Przeciwległe schody (jeśli istnieją), zostaną zniszczone.",
	["restore"] = "To zaklęcie przywoła Końcową Kulę do wybranej platformy. Uzyskaj rangę DEFENDER, aby zredukować koszt do 2 Mana. Uzyskaj rangę SAVIOUR, aby przyspieszyć poruszanie się kuli podczas zaklęcia.",
	["split"] = "To zaklęcie odtworzy schody w przeciwnym kierunku. Odtworzone schody będą normalne, bez względu na rodzaj oryginalnych schodów. Uzyskaj rangę PROTECTOR, aby odtwarzać dowolne nieprzeklęte schody.",
	["shrinkabove"] = "To zaklęcie skurczy powyższe schody, pozwalając Ci przejść naokoło.",
	["link"] = "To zaklęcie stworzy most energetyczny pomiędzy platformami na 60 sekund. Mosty nie blokują graczy pod nimi. Uzyskaj rangę CREATOR, aby użyć tego zaklęcia w dowolnym nieprzeklętym kierunku.",
	["portal"] = "To zaklęcie stworzy portal, który przeniesie wszystkich graczy o jedną platformę wyżej. Portal będzie aktywny przez 60 sekund.",

	["summoner"] = timed ..  "Możesz stworzyć dowolną ilość schodów przez minutę. Skacz po strzałkach, aby tworzyć kolejne schody." .. string.format(timedExtra,RankData.PATRON[7].name,"graczy PATRON",RankData.PATRON[3].name),
	["patronrigevent"] = rig .."PATRON. Ustawka PATRON, po aktywacji, podaruje 1 Mana aktywującemu graczowi. Jeśli gracz ma już maksimum Many, schody się nie aktywują. Po aktywacji schody zamienią się w normalne.",
	["patronevent"] = fill ..  "Stworzone schody będą normalne.",
	["patronaltevent"] = event .. "Skurczenia.",
	["patronmode"] = string.format(mode,"PATRON","Ustawka PATRON","Skurczenia"),
	["patronrefill"] = overload,
	["patronunion"] = union,

	--JOKER
	["flip"] = "To zaklęcie wywraca schody, tak że góra staje się dołem, dół górą. Wywrócone schody można ponownie wywrócić.",
	["flipabove"] = "To zaklęcie wywraca powyższe schody, tak że góra staje się dołem, dół górą. Wywrócone schody można ponownie wywrócić.",
	["fake"] = "To zaklęcie stworzy oszukane schody w wybranym kierunku. Przeciwległe schody (jeśli istnieją), zostaną zniszczone. Każdy gracz (z Tobą włącznie), który będzie próbował na nie wejść, spadnie przez nie. Jedyni odporni na ten efekt to JOKER z rangą TRICKSTER, oraz gracze w trybie Unii z Duchem.",
	["invisible"] = "To zaklęcie stworzy niewidzialne schody. To zaklęcie nie jest w stanie zniszczyć przeciwległych schodów, więc można je używać tylko w pustych przedziałach. Uzyskaj rangę JESTER, aby wykrywać niewidzialne schody i móc wyłączyć opcję automatycznego odkrywania.",
	["disco"] = "To zaklęcie zamieni schody w tryb dyskotekowy. Każdy gracz (łącznie z Tobą) zatrzyma się, aby potańczyć przez 5 sekund (przeważnie dwa razy). Uzyskaj rangę COMIC, aby uodpornić się na magię muzyki.",
	["trap"] = "To zaklęcie zamieni platformę w pułapkę na 60 sekund. Każdy gracz (łącznie z Tobą), który nadepnie na pułapkę, spadnie na platformę poniżej. Uzyskaj rangę JOKESTER aby wykrywać pułapki. Uzyskaj rangę TRICKSTER, aby być odpornym na działanie pułapki.",

	["flipper"] = timed ..  "Pozwoli Ci na wywrócenie nieograniczonej ilości schodów w ciągu jednej minuty. Zawsze powyższe schody zostaną wywrócone w pierwszej kolejności. Jeśli ich nie ma, albo nie jest możliwe ich wywrócenie, wtedy poniższe schody będą wywrócone."  .. string.format(timedExtra,RankData.JOKER[7].name,"graczy JOKER",RankData.JOKER[3].name),
	["jokerrigevent"] = rig .. "JOKER. Ustawka JOKER, po aktywacji, wywróci schody.",
	["jokerevent"] = event .. "Niewidzialności.",
	["jokeraltevent"] = event .. "Wywrócenia.",
	["jokermode"] = string.format(mode,"JOKER","Ustawka JOKER","Niewidzialności"),
	["jokerrefill"] = overload,
	["jokerunion"] = union,

	--WICKED
	["destroy"] = "To zaklęcie unicestwia schody. W przeciwieństwie do innych zaklęć, zadziała na każdy rodzaj schodów. Uzyskaj rangę VILE, aby rzucić to zaklęcie za darmo. Ranga VICIOUS będzie Ci dodawać 1 Mana za niszczenie specjalnych schodów. Ranga ANNIHILATOR pozwoli na niszczenie przeklętych schodów.",
	["destroyabove"] = "To zaklęcie unicestwia powyższe schody. W przeciwieństwie do innych zaklęć, zadziała na każdy rodzaj schodów. Uzyskaj rangę VICIOUS, aby uzyskać 1 Mana za niszczenie specjalnych schodów. Ranga ANNIHILATOR pozwoli na niszczenie przeklętych schodów.",
	["bend"] = "To zaklęcie wygina schody do góry. Użyj je aby się dostać do powyższej platformy.",
	["damage"] = "To zaklęcie uszkadza schody, zamieniając je w obby. Jeśli spróbujesz je pokonać, pamiętaj o pauzie na skoki. Uzyskaj rangę DESTROYER, a będziesz mógł chodzić po obby jak po normalnych schodach.",
	["flatten"] = "To zaklęcie wygnie przeciwległe schody w dół, tworząc most pomiędzy platformami. Możesz również użyć to zaklęcie na schodach w celach sabotażowych.",
	["wall"] = "To zaklęcie utworzy energetyczną ścianę i most do przeciwległej platformy na 60 sekund. Tylko klasa WICKED i Unie z Duchem mogą przejść przez ścianę i chodzić po moście.",

	["bender"] = timed .. "Pozwala na wygięcie do góry nieograniczonej liczby schodów, przez minutę. Zarówno powyższe i poniższe schody zostaną wygięte, jeśli będzie to możliwe."  .. string.format(timedExtra,RankData.WICKED[7].name,"graczy WICKED",RankData.WICKED[3].name),
	["wickedrigevent"] = rig .. "WICKED. Ustawka WICKED, po aktywacji, zniszczy schody. Uzyskaj rangę DEVIL, aby móc chodzić po Ustawce WICKED, jak po zwykłych schodach.",
	["wickedevent"] = event .. "Zniszczenia. Wieża się nie zregeneruje.",
	["wickedaltevent"] = "To jest zaklęcie Zdarzeniowe. WSZYSTKIE schody zostaną zniszczone, a klątwy usunięte. Bez wyjątków. Po tym zaklęciu, wieża się zregeneruje.",
	["wickedmode"] =  string.format(mode,"WICEKD","Ustawka WICKED","Wygięcie"),
	["wickedrefill"] = overload,
	["wickedunion"] = union,

	--KEEPER
	["move"] = "To zaklęcie przesunie schody w poziomie, niszcząc schody (jeśli istnieją) w docelowym przedziale. Po rzuceniu na schodach pojawią się strzałki pokazujące możliwe kierunki. Skocz na odpowiedniej strzałce, aby przesunąć schody w wybranym kierunku. Nie można przesuwać schodów poza teren gry. Uzyskaj rangę CONTROLLER, aby przesuwać dowolne nieprzeklęte schody.",
	["rotate"] = "To zaklęcie obróci schody w poziomie, niszcząc schody (jeśli istnieją) w docelowym przedziale. Po rzuceniu na schodach pojawią się strzałki pokazujące możliwe kierunki. Skocz na odpowiedniej strzałce, aby obrócić schody w wybranym kierunku. Nie można obracać schodów poza teren gry. Uzyskaj rangę CONTROLLER, aby obracać dowolne nieprzeklęte schody.",
	["moveup"] = "To zaklęcie przesunie schody do góry, niszcząc schody (jeśli istnieją) w docelowym przedziale. Nie można przesuwać schodów poza teren gry. Uzyskaj rangę CONTROLLER, aby przesuwać dowolne nieprzeklęte schody.",
	["movedown"] = "To zaklęcie naprawi schody. Jeśli schody są już normalne, zaklęcie nie zadziała. Uzyskaj rangę CAPTAIN, aby rzucać to zaklęcie za darmo. Ranga ADMIRAL pozwoli na naprawianie przeklętych schodów i usuwanie klątw.",
	["moverandom"] = "To zaklęcie przesunie bądź obróci powyższe schody w losowym kierunku, niscząc schody (jeśli istnieją) w docelowym przedziale. Uzyskaj rangę OPERATOR, aby uniknąć szansy na przesunięcie schodów w dół. Ranga CONTROLLER pozwoli na przesuwanie dowolnych nieprzeklętych schodów.",
	["rig"] = "To zaklęcie przesunie bądź obróci schody w losowym kierunku, niszcząc schody (jeśli istnieją) w docelowym przedziale. Uzyskaj rangę OPERATOR, aby uniknąć szansy na przesunięcie schodów w dół. Ranga CONTROLLER pozwoli na przesuwanie dowolnych nieprzeklętych schodów.",

	["ascension"] = timed .. "Pozwala na przesunięcie dowolnej ilości schodów w górę, przez minutę."  .. string.format(timedExtra,RankData.KEEPER[7].name,"graczy KEEPER",RankData.KEEPER[3].name),
	["keeperrigevent"] = rig .. "KEEPER. Ustawka KEEPER, po aktywacji, przesunie lub obróci schody w losowym kierunku. Uzyskaj rangę OPERATOR, aby uniknąć szansy na przesunięcie schodów w dół. Uzyskaj rangę SENTINEL, aby mieć możliwość uniknięcia aktywacji.",
	["keeperevent"] = event .. "Losowe Przesunięcie. Przed wykonaniem, trzeba wybrać tryb miękki bądź siłowy. Wszystkie normalne schody zostaną przesunięte bądź obrócone w losowy sposób. Tryb miękki przetasuje schody, unikając kolizji. Tryb siłowy spowoduje duże zniszczenia.",
	["keeperaltevent"] = "To jest zaklęcie Zdarzeniowe. Naprawi wszystkie schody w grze, łącznie z przeklętymi. W przeciwieństwie jednak do Czystki WICKED, nie usunie przeklętych przediałów.",
	["keepermode"] =  "To jest zaklęcie Dronów. Zamieni tryb Dronów na KEEPER. W tym trybie Drony będą zaklinać normalne schody zaklęciami Ustawka Keeper lub dowolne nieprzeklęte schody zaklęciem Losowe Przesunięcie. Jeśli schodów będzie za mało lub za dużo, Drony zignorują tryb i będą tworzyć lub niszczyć schody.",
	["keeperrefill"] = overload,
	["keeperunion"] = union,

	--SPECTRE
	["phantom"] = "To zaklęcie stworzy tymczasowe schody w wybranym kierunku. Przeciwległe schody (jeśli istnieją), zostaną zniszczone. Tymczasowe schody będą szybko zanikać, aż znikną całkowicie.",
	["ghost"] = "To zaklęcie zamieni powyższe schody w formę duchową. Możesz przejść przez takie schody, ale nie możesz po nich chodzić. Wyjątkiem są gracze SPECTRE z rangą ÆTHER i gracze w Unii z Duchem. Użyj ponownie tego zaklęcia, aby odczarować schody.",
	["shadow"] = "To zaklęcie zamieni schody w formę duchową. Możesz przejść przez takie schody, ale nie możesz po nich chodzić. Wyjątkiem są gracze SPECTRE z rangą ÆTHER i gracze w Unii z Duchem. Uzyskaj rangę PHANTOM, aby rzucać to zaklęcie za darmo. Użyj ponownie tego zaklęcia aby odczarować schody.",
	["horizontal"] = "To zaklęcie przeteleportuje Cię w wybranym kierunku. Możesz się przeteleportować przez dowolne nieprzeklęte schody, które są na drodze.",
	["random"] = "To zaklęcie przeteleportuje Cię na losową platformę, na tym samym poziomie.",
	["vertical"] = "To zaklęcie przeteleportuje Cię do góry, na platformę powyżej.",

	["traveller"] = timed ..  "Pozwala na użycie zaklęcia Poziomy Teleport nieograniczoną liczbę razy przez minutę."  .. string.format(timedExtra,RankData.SPECTRE[7].name,"graczy SPECTRES",RankData.SPECTRE[3].name),
	["spectrerigevent"] = rig .. "SPECTRE. Ustawka SPECTRE, po aktywacji, sublimuje schody w 50% przypadków. Uzyskaj rangę VISION, aby mieć możliwość uniknięcia aktywacji.",
	["spectreevent"] = event .. "Losowe Duchowe Przesunięcie. Podczas ruchu schody będą w trybie duchowym. Przed wykonaniem, trzeba wybrać tryb miękki bądź siłowy. Wszystkie normalne schody zostaną przesunięte bądź obrócone w losowy sposób. Tryb miękki przetasuje schody, unikając kolizji. Tryb siłowy spowoduje duże zniszczenia.",
	["spectrealtevent"] = event .. "Sublimacji. Uzyskaj rangę ÆTHER aby móc chodzić po duchowych schodach. Gracze w Unii z duchem również mogą się poruszać po takich schodach.",
	["spectremode"] = string.format(mode,"SPECTRE","Ustawka SPECTRE","Losowe Duchowe Przesunięcie"),
	["spectrerefill"] = overload,
	["spectreunion"] = union,

	--HACKER
	["dash"] = "To zaklęcie przeteleportuje Cię w wybranym kierunku. Nie możesz się teleportować przez blokujące schody. Uzyskaj rangę CRACKER, aby przyspieszyć wykonanie zaklęcia o 50%.",
	["blink"] = "To zaklęcie przeteleportuje Cię naokoło blokujących schodów. Schody mogą być specjalne, ale muszą blokować drogę i nie mogą być przeklęte. Uzyskaj rangę EXPLOITER aby przyspieszyć to zaklęcie o 50%.",
	["swap"] = "To zaklęcie przeteleportuje Cię w miejsce gdzie znajduje się Twój Duch. W przeciwieństwie do innych bazowych zaklęć, można je wykonać w dowolnym miejscu.",
	["slide"] = "To zaklęcie zamieni schody w Schody Ruchome. Możesz wybrać kierunek działania. Uzyskaj rangę SCRIPTER aby Będą się uaktywniać gdy znajdą się na nich gracze. Uzyskaj rangę Scripter, aby mieć możliwość bycia odpornym na działanie takich schodów.",
	["slideup"] = "To zaklęcie przeteleportuje przeciwległe schody w Twoim kierunku. Nie muszą być normalne, ale nie mogą być przeklęte. Jeśli były specjalne, to zostaną naprawione podczas teleportacji.",
	["glitch"] = "To zaklęcie przeteleportuje schody i Ciebie na inny przedział na tym samym poziomie. Dojdź do ragi ZERO, aby przeteleportować schody do przedziału przy Kuli Końcowej, jeśli już jesteś na najwyższym poziomie.",

	["hack"] = timed .. "Pozwala na użycie zaklęcia Ruchome Schody nieogrniczoną liczbę razy przez minutę. Jeśli nad tobą znajdują się jakieś nieprzeklęte blokujące schody, zostaną one zniszczone." .. string.format(timedExtra,RankData.HACKER[7].name,"graczy HACKER",RankData.HACKER[3].name),
	["hackerrigevent"] = rig .. "HACKER. Ustawka HACKER, po aktywacji, przeteleportuje gracza i schody na inny losowy przedział na tym samym poziomie. Tylko aktywujący gracz zostanie przeniesiony. Uzyskaj rangę REAPER, aby mieć możliwość uniknięcia aktywacji.",
	["hackerevent"] = event .. "Ruchome Schody w losowym kierunku.",
	["hackeraltevent"] = event ..  "Ruchome Schody w kierunku do góry.",
	["hackermode"] =  string.format(mode,"HACKER","Ustawka HACKER","Ruchome Schody w losowym kierunku"),
	["hackerrefill"] = overload,
	["hackerunion"] =  union,

	--THIEF
	["steal"] = "To zaklęcie pozwala na kradzież schodów. To zaklęcie (albo Ukradnij Powyżej) jest wymagane, aby rzucić pozostałe bazowe zaklęcia klasy THIEF. Uzyskaj rangę HIJACKER, aby móc skraść dowolne, nieprzeklęte schody. Uzyskaj rangę BANDIT i OUTLAW aby móc odpowiednio kraść 2 i 3 zestawy schodów jednocześnie.",
	["stealabove"] = "To zaklęcie pozwala na kradzież powyższych schodów. To zaklęcie (albo Ukradnij Poniżej) jest wymagane, aby rzucić pozostałe bazowe zaklęcia klasy THIEF. Uzyskaj rangę HIJACKER, aby móc skraść dowolne, nieprzeklęte schody. Uzyskaj rangę BANDIT i OUTLAW aby móc odpowiednio kraść 2 i 3 zestawy schodów jednocześnie.",
	["place"] = "To zaklęcie umiejscowi schody w wybranym kierunku. Jednakże nie jest w stanie zniszczyć przeciwległych schodów, więc można je używać tylko na pustych przedziałach. Uzyskaj rangę ROBBER, aby umiejscowić schody na innych normalnych schodach, tworząc schody krzyżowe.",
	["uppass"] = "To zaklęcie umiejscowi schody w formie spiralnej. Można je używać tylko na zewnętrznych platformach i pozostaną w grze przez minutę.",
	["sidepass"] = "To zaklęcie umiejscowi schody w formie obejścia w wybranym, nieprzeklętym kierunku. Obejście pozostanie w grze przez minutę.",
	["drop"] = "To zaklęcie pozbędzie się skradzionych schodów za darmo. Musisz jednak znaleźć wolny, nieprzeklęty przedział. Porzucone schody będą płaskie.",

	["heist"] = timed .. "Pozwala na użycie zaklęcia Umiejscowij Schody nieograniczoną liczbę razy przez minutę. W przeciwieństwie do zwykłego zaklęcia, uprzednia kradzież nie jest wymagana." .. string.format(timedExtra,RankData.THIEF[7].name,"graczy THIEF",RankData.THIEF[3].name),
	["thiefrigevent"] = rig .. "THIEF. Ustawka THIEF, po aktywacji, ukradnie 1 Mana aktywującemu graczowi i doda tę Manę do twojego zasobnika. Nie dostaniesz Many jak już masz maksimum Many, albo jak zmieniłeś(aś) klasę.",
	["thiefevent"] = event .. "Płaskie Schody.",
	["thiefaltevent"] = "To jest zaklęcie zdarzeniowe. Stworzy obejścia na każdym przedziale naokoło wieży i na każdym poziomie. Wyjątkiem są przeklęte przedziały.",
	["thiefmode"] = string.format(mode,"THIEF","Ustawka THIEF","Kradzież lub Umiejscowij"),
	["thiefrefill"] = overload,
	["thiefunion"] = union,

	--ARCHON
	["splitside"] = "To zaklęcie połączy wrotami schody ze innymi schodami w wybranym kierunku ruchu. Jeśli nie ma tam schodów, zostaną one stworzone. Uzyskaj rangę PRODIGY aby nadpisywać istniejące połączenia. Ranga ILLUMINATI pozwoli na ignorowanie poziomych połączeń.",
	["splitrotate"] = "To zaklęcie połączy wrotami schody ze innymi schodami w wybranym kierunku obrotu. Jeśli nie ma tam schodów, zostaną one stworzone. Uzyskaj rangę PRODIGY aby nadpisywać istniejące połączenia. Ranga ILLUMINATI pozwoli na ignorowanie poziomych połączeń.",
	["splitup"] = "To zaklęcie połączy wrotami schody ze schodami powyżej. Jeśli nie ma schodów powyżej, zostaną one stworzone. Uzyskaj rangę PRODIGY aby nadpisywać istniejące połączenia. Ranga SAGE uodporni Cię na połączania w dół.",
	["cancelsplit"] = "To zaklęcie usunie wrota ze schodów. Uzyskaj rangę DISCIPLE aby móc również usuwać wrota platform. Ranga SCHOLAR pozwoli na używanie tego zaklęcia za darmo.",
	["splitrandom"] = "To zaklęcie połączy wrotami schody z innymi schodami w losowym przedziale, na tym samym poziomie. Jeśli nie ma tam schodów, zostaną one stworzone. Uzyskaj rangę PRODIGY aby nadpisywać istniejące połączenia. Ranga ILLUMINATI pozwoli na ignorowanie poziomych połączeń.",
	["splitforward"] = "To zaklęcie połączy wrotami platformę z inną platformą w wybranym kierunku. Uzyskaj rangę DISCIPLE aby móc usuwać połączenia platform. Nieprzeklęte Schody na drodze nie zablokują zaklęcia. Uzyskaj rangę ILLUMINATI, aby móc ignorować wrota platform.",

	["splitter"] = timed .. "Pozwala na użycie zaklęcia Wrota Platform nieograniczoną ilość razy przez minutę." .. string.format(timedExtra,RankData.ARCHON[7].name,"graczy ARCHON",RankData.ARCHON[3].name), 
	["archonrigevent"] = rig .. "ARCHON. Ustawka ARCHON, po aktywacji, przeteloportuje gracza na drugi koniec schodów (przez blokujące schody), z wyjątkiem schodów z klątwą.",
	["archonevent"] = event .. "Losowe Wrota.",
	["archonaltevent"] = event .. "Wrota Do Góry.",
	["archonmode"] = string.format(mode,"ARCHON","Ustawka ARCHON","Losowe Wrota"),
	["archonrefill"] = overload,
	["archonunion"] =  union,

	--DRIFTER
	["indrift"] = "To zaklęcie stworzy tymczasową deskę surfingową, która przeniesie Cię na platformę w wybranym kierunku. Przedział musi być wolny od klątw.",
	["updrift"] = "To zaklęcie zamieni platformę w windę do powyższej platformy. Obie platformy zostaną zregenerowane po pewnym czasie. Uzyskaj rangę VAGABOND aby przyspieszyć windę. Ranga TRAVELLER pozwoli na dopalenie windy do kolejnego poziomu. Ranga STRIDER pozwoli na kolejne dopalenie windy.",
	["diagdrift"] = "To zaklęcie zamieni platformę w windę poruszającą się poziomo po skosie w wybranym kierunku, lub naokoło wieży, jeśli w wybranym kierunku nie ma platformy.",
	["spin"] = "To zaklęcie obróci schody o 180 stopni. Uzyskaj rangę NOMAD, aby móc obracać dowolne, nieprzeklęte schody.",
	["outdrift"] = "To zaklęcie zdryfuje schody w losowym kierunku i w losowej orientacji. Uzyskaj rangę NOMAD aby móc zdryfować już zdryfowane schody.",
	["driftabove"] = "To zaklęcie zdryfuje powyższe schody w taki sposób, abyś mógł/mogła przejść pod nimi i wspiąć się po nich w razie potrzeby.",

	["riser"] = timed .. "Pozwala na użycie zaklęcia Winda nieograniczoną ilość razy przez minutę. Możesz również dopalać windy tym zaklęciem, jeśli masz odpowiednią rangę." .. string.format(timedExtra,RankData.DRIFTER[7].name,"graczy DRIFTER",RankData.DRIFTER[3].name), 
	["drifterrigevent"] = rig .. "DRIFTER. Ustawka DRIFTER, po aktywacji, obróci schody o 180 stopni. Uzyskaj rangę VOYAGER, aby mieć możliwość uniknięcia aktywacji.",
	["drifterevent"] = event .. "Losowy Dryf.",
	["drifteraltevent"] = event .. "Podnieś Schody.",
	["driftermode"] = string.format(mode,"DRIFTER","Ustawka DRIFTER","Losowy Dryf"),
	["drifterrefill"] = overload,
	["drifterunion"] = union,


	--HERETIC
	["createcursed"] = "To zaklęcie stworzy przeklęte schody w wybranym kierunku. Przeciwległe schody, jeśli istnieją, zostaną zniszczone. Uzyskaj rangę BANISHED, aby móc również demolować przeciwległe przeklęte schody.",
	["curse"] = "To zaklęcie przeklnie lub usunie przeklnięcie, w zależności od tego czy schody są już przeklęte.",
	["curseabove"] = "To zaklęcie przeklnie lub usunie przekleństwo z powyższych schodów, w zależności od tego czy schody są już przeklęte. Schody na chwilę się uniosą, pozwalając Ci przejść.",
	["curseinter"] = "Dzięki temu zaklęciu przeskoczysz do platformy w wybranym kierunku, pod warunkiem, że nie ma schodów w drodze. W przedziale powstanie klątwa, więc kolejni gracze nie będą w stanie go użyć. Uzyskaj rangę INFIDEL, aby móc przeskoczyć przez przeklęty przedział, usuwając jednocześnie klątwę.",
	["autodown"] = "Użyj tego zaklęcia, aby utworzyć i podnieść specjalną, lustrzaną sekcję dolnej części schodów. Tylko gracze HERETIC i gracze w trybie Unii z Duchem mogą chodzić po takiej sekcji.",
	["autoup"] = "Użyj tego zaklęcia, aby utworzyć specjalną, lustrzaną sekcję górnej części przeciwległych schodów, która opadnie i da Ci do nich dostęp. Tylko gracze HERETIC i gracze w trybie Unii z Duchem mogą chodzić po takiej sekcji. Możesz również użyć tego zaklęcia na schodach w celach sabotażowych.",

	["malediction"] = timed .. "Pozwala na użycie zaklęcia Wywołaj nieograniczoną ilość razy przez minutę. Uzyskaj rangę BANISHED, aby móc również demolować przeciwległe przeklęte schody." .. string.format(timedExtra,RankData.HERETIC[7].name,"graczy HERETIC",RankData.HERETIC[3].name), 
	["hereticrigevent"] = rig .. "HERETIC. Ustawka HERETIC, po aktywacji, opęta gracza. Opętany gracz nie może skakać i używać zaklęć do czasu odnalezienia Many. Uzyskaj rangę UNBELIEVER, aby uodpornić się na tą ustawkę. Uzyskaj rangę EXILED, aby uzyskać 1 Mana, za każdym razem gdy ktoś zostanie opętany.",
	["hereticevent"] = event .. "Losowa Schizma.",
	["hereticaltevent"] = event .. "Przeklnięcie.",
	["hereticmode"] = string.format(mode,"HERETIC","Ustawka HERETIC","Losowa Schizma"),
	["hereticrefill"] = overload,
	["hereticunion"] =  union,

	--SPLICER
	["twistside"] = "To zaklęcie zakręci schodami i połączy je z sąsiadującymi schodami po lewej lub po prawej. Jeśli nie ma schodów w wybranym kierunku, zostaną one stworzone. Uzyskaj rangę TRANSFORMER, aby używać tego zaklęcia na już zakręconych schodach.",
	["twistrotate"] = "To zaklęcie zakręci schodami i połączy je z sąsiadującymi schodami po przekątnej. Jeśli nie ma schodów w wybranym kierunku, zostaną one stworzone. Uzyskaj rangę TRANSFORMER, aby używać tego zaklęcia na już zakręconych schodach.",
	["twistup"] = "To zaklęcie zakręci schodami i połączy je z sąsiadującymi schodami u góry.  Jeśli nie ma schodów w wybranym kierunku, zostaną one stworzone. Uzyskaj rangę TRANSFORMER, aby używać tego zaklęcia na już zakręconych schodach.",
	["canceltwist"] = "To zaklęcie wyprostuje zakręcone schody. Uzyskaj rangę COMBINER, aby używać tego zaklęcia z dala od zakręconych schodów. Uzyskaj rangę MIXER, aby używać tego zaklęcia za darmo. Uzyskaj rangę OPTIMUS, aby odzyskać 1 Mana za każde udane wyprostowanie.",
	["split2"] = "To zaklęcie podzieli schody na dwa przeciwne kierunki. Dzięki temu dostępne będą wszystkie 4 platformy.",
	["splitalt"] = "To zaklęcie podzieli schody na dwie równoległe części, pozwalając Ci ominąć blokujące schody.",

	["twister"] = timed .. "Pozwala na użycie zaklęcia Podziel lub Podziel do Przodu nieograniczoną ilość razy przez minutę. Odpowiednie zaklęcie zostanie użyte w zależności od sytuacji." .. string.format(timedExtra,RankData.SPLICER[7].name,"graczy SPLICER",RankData.SPLICER[3].name), 
	["splicerrigevent"] = rig .. "SPLICER. Ustawka SPLICER, po aktywacji, zakręci schodami w losowym kierunku. Uzyskaj rangę ASSEMBLER, aby mieć możliwość uniknięcia aktywacji.",
	["splicerevent"] = event .. "Losowe Połączenie.",
	["spliceraltevent"] = event .. "Podziel do Przodu.",
	["splicermode"] = string.format(mode,"SPLICER","Ustawka SPLICER","Losowe Połączenie"),
	["splicerrefill"] = overload,
	["splicerunion"] = union,

	--NECROMANCER
	["createdual"] = "To zaklęcie stworzy Podwójne schody dla Ciebie i Twojego ducha, także gracze w jego pobliżu mogą również ich użyć. Uzyskaj rangę SKELETON, aby schody tworzone przez Ducha ignorowały przeklęte schody i przedziały na drodze. Uzyskaj rangę LICH, aby niszczyć przeciwległe przeklęte schody tym zaklęciem.",
	["copyplatform"] = "To zaklęcie skopiuje schody z platformy Ducha do Twojej platformy i vice versa. Platformy będą swoim lustrzanym odbiciem. Skopiowane schody zawsze będą normalne. Uzyskaj rangę REVENANT, aby to zaklęcie usuwało klątwy w razie potrzeby.",
	["soulbridge"] = "To zaklęcie utworzy most po przekątnej między platformami, który pozostanie w grze przez minutę. Twój Duch również stworzy most w przeciwnym kierunku, z wyjątkiem środka planszy. Mosty obrócą się o 90 stopni, gdy jakiś gracz na nich podskoczy.",
	["undeadabove"] = "To zaklęcie usunie duszę ze schodów nad graczem oraz nad duchem. Jeśli nie ma schodów nad duchem, zostaną one stworzone. Po bezdusznych schodach można chodzić i można przez nie przenikać, ale niestety znikną z gry po dwóch minutach.",
	["revival"] = "Użyj tego zaklęcia, aby utworzyć Punkt Przywracania, tam gdzie aktualnie znajduje się Twój Duch. Jeśli podczas wspinaczki spadniesz, lub znajdziesz się poniżej tego punktu, zostaniesz tam automatycznie teleportowany(a). Punkt znika po użyciu, stworzeniu nowego, dokończeniu wspinaczki czy zmianie klasy. Uzyskaj rangę ACOLYTE, aby przywołać Kulę Końcową do tego punktu, jeśli akutalnie znajdujesz się na najwyżym poziomie.",
	["regen"] = "Użyj tego zaklęcia, aby odzyskać 6 punktów Many raz na wspinaczkę. Gracze w pobliżu Twojego ducha dostaną po 3 punkty Many. Uzyskaj rangę DEATHBRINGER aby odzyskać 10 punktów i po 5 punktów dla graczy w pobliżu Ducha.", 

	["duality"] = timed .. "Pozwala na użycie zaklęcia Stwórz Podwójne nieograniczoną ilość razy przez minutę. Uzyskaj rangę LICH, aby demolować przeklęte schody na Twej drodze." .. string.format(timedExtra,RankData.NECROMANCER[7].name,"graczy NECROMANCER",RankData.NECROMANCER[3].name), 
	["necromancerrigevent"] = rig .. "NECROMANCER. Ustawka NECROMACER, po aktywacji, usunie ze schodów duszę i spowoduje ich zanikanie.",
	["necromancerevent"] = fill ..  "Stworzone schody będą bezduszne i zanikną po dwóch minutach.",
	["necromanceraltevent"] = event .. "Usuń Duszę. Schody zanikną po dwóch minutach.",
	["necromancermode"] = string.format(mode,"NECROMANCER","Ustawka NECROMANCER","Usuń Duszę"),
	["necromancerrefill"] = overload,
	["necromancerunion"] = union,

	--REAVER
	["createmirrored"] = "To zaklęcie utworzy schody ze zwierciadłem pośrodku. Każdy gracz, który przejdzie przez zwierciadło, połączy się z Duchem. Ponowne przejście rozdzieli takie połączenie. Będąc połączonym(ą) z Duchem, możesz chodzić po Lustrach, ale Duch nie będzie zbierał dla Ciebie Many.",
	["bigmirror"] = "To zaklęcie stworzy Wielkie Lustro na aktualnym Poziome na 10 sekund. Tylko gracze połączeni z Duchem, lub w Unii z Duchem, mogą stąpać po lustrach. Wielkie Lustro usunie wszystkie Małe Lustra z tego poziomu. Uzyskaj rangę PRESENCE, aby wydłużyć żywotność Lustra do 15 sekund.",
	["smallmirror"] = "To zaklęcie stworzy Małe Lustro w wybranym kierunku na 6 sekund. Tylko gracze połączeni z Duchem, lub w Unii z Duchem, mogą stąpać po lustrach. Uzyskaj rangą PRESENCE, aby wydłużyć żywotność Lustra do 9 sekund.",
	["outermirror"] = "To zaklęcie stworzy Zwierciadło na Obrzeżu wieży i siostrzane Zwierciadło po drugiej stronie mapy. Gracze przechodzący przez to Zwierciadło połączą się lub rozdzielą się z Duchem i zostaną przeteleportowani na drugą stronę mapy. Zwierciadło zniknie po minucie. Będąc połączonym(ą) z Duchem możesz chodzić po Lustrach, ale Duch nie będzie zbierał dla Ciebie Many.",
	["merge"] = "Użyj tego zaklęcia aby ręcznie połączyć się z Duchem, bez użycia zwierciadła. Uzyskaj rangę REPLICA, aby móc używać tego zaklęcia również do rozłączenia się z Duchem. Uzyskaj rangę POLTERGEIST, aby łączyć i rozdzielać z Duchem pobliskich graczy. Będąc połączonym(ą) z Duchem możesz chodzić po Lustrach, ale Duch nie będzie zbierał dla Ciebie Many.",
	["oneway"] = "To zaklęcie zamieni powyższe schody w schody lustrzane, pozwalając graczom na przenikanie przez nie. Tylko gracze połączeni z Duchem, lub w Unii z Duchem, mogą stąpać po lustrzanych schodach.",

	["reflection"] = timed .. "Pozwala na użycie zaklęcia Wielkie Lustro nieograniczoną ilość razy przez minutę. Łączenie z Duchem będzie następowało automatycznie." .. string.format(timedExtra,RankData.REAVER[7].name,"graczy REAVER",RankData.REAVER[3].name), 
	["reaverrigevent"] = rig .. "REAVER. Ustawka REAVER, po aktywacji, odbije perspektywę gracza i będzie on musiał kontrolować swojego awatara z perspektywy Ducha, dopóki nie znajdzie Many. Odbici gracze nie mogą używać Zwierciadeł. Uzyskaj rangę WIGHT, aby uodpornić się na tę ustawkę.",
	["reaverevent"] = event .. "Losowe Schody Jednokierunkowe. Jednokierunkowe Schody działają jak Schody Zwierciadlane, ale można przez nie przejść tylko w jednym kierunku. Gracze REAVER, mogą przejść w obu kierunkach.",
	["reaveraltevent"] = event .. "Lustrzane Schody.",
	["reavermode"] = string.format(mode,"REAVER","Ustawka REAVER","Losowe Schody Jednokierunkowe"),
	["reaverrefill"] = overload,
	["reaverunion"] = union,

	--GREMLIN
	["tram"] = "To zaklęcie stworzy Schody Tramwajowe w wybranym kierunku. Schody tramwajowe mają tylko połowę normalnej długości, ale za to przemieszczą się do celu po utworzeniu. Aby schody wróciły na miejsce, należy na nich podskoczyć bez aktywnego zaklęcia. Uzyskaj rangę FIEND, aby przywałać pobliskie Schody Tramwajowe do platformy.",
	["screwdown"] = "To zaklęcie zamieni schody w Szalone Schody. Szalone Schody będą wirować pomiędzy sześcioma platformami, wykonując pełną drogę trzy razy. Możesz wybrać początkowy kierunek wirowania. Uzyskaj rangę DAEMON, aby przywołać Szalone Schody do platformy.",
	["screwup"] = "To zaklęcie zamieni powyższe schody w Szalone Schody. Szalone Schody będą wirować pomiędzy sześcioma platformami, wykonując pełną drogę trzy razy. Początkowy kierunek będzie losowy. Uzyskaj rangę DAEMON, aby przywołać Szalone Schody do platformy.",
	["revolve"] = "To zaklęcie zamieni schody w wirujące śmigło. Możesz wybrać kierunek rotacji. Schody się na chwilę zatrzymają, po każdym półobrocie.",
	["trapstairs"] = "To zaklęcie zamieni schody w pułapkę. Po aktywacji pułapki, schody zawirują, upuszczając nieostrożnych graczy. Uzyskaj rangę GOBLIN, aby móc wykrywać takie pułapki. Uzyskaj rangę DIABLO, aby uodpornić się na Schody-Pułapki.",
	["spinplatform"] = "To zaklęcie zakręci platformą i wszystkimi przylegającymi schodami (również przeklętymi!), w wybranym kierunku. Wszystkie schody będą podczas działania tego efektu, odporne na zaklęcia. Po każdym ćwierćobrocie platforma na chwilę się zatrzyma. Po pełnym obrocie, wszystko wróci do normy.",

	["tramway"] = timed .. "Pozwala na użycie zaklęcia Stwórz Tramwajowe nieograniczoną ilość razy przez minutę." .. string.format(timedExtra,RankData.GREMLIN[7].name,"graczy GREMLIN",RankData.GREMLIN[3].name), 
	["gremlinrigevent"] = rig .. "GREMLIN. Ustawka GREMLIN, po aktywacji, zahipnotyzuje gracza do czasu odnalezienia Many. Zahipnotyzowani gracze będą mieć odwrócone sterowanie. Uzyskaj rangę HOBGOBLIN, aby uodpornić się na tę ustawkę.",
	["gremlinevent"] = event .. "Losowe Zakręcone Schody.", 
	["gremlinaltevent"] = fill .. "Stworzone Schody będą Tramwajowe.",
	["gremlinmode"] = string.format(mode,"GREMLIN","Ustawka GREMLIN","Losowe Zakręcone Schody"),
	["gremlinrefill"] = overload,
	["gremlinunion"] = union,


	--CHAMELEON
	["chamdown"] = "To było zaklęcie klasy KEEPER, zanim zostało odrzucone. Przesunie schody w dół, jeśli jest to możliwe. Jeśli Twoja klasa KEEPER jest ulepszona do co najmniej rangi CAPTAIN, możesz również przesunąć dowolne nieprzeklęte schody.",
	["chamdraw"] = "To było zaklęcie klasy HERETIC, zanim zostało odrzucone. Zamieni schody w most zwodzony. Uczyni to zejście niemożliwe, chyba że ktoś aktywuje most od dołu.",
	["oneways"] = "To było zaklęcie klasy REAVER, zanim zostało odrzucone. Zamieni ono schody w Jednokierunkowe Schody w wybranym kierunku. Jednokierunkowe Schody działają jak Schody Zwierciadlane, ale można przez nie przejść tylko w jednym kierunku. Gracze REAVER, mogą przejść w obu kierunkach.",
	["cork"] = "To było zaklęcie klasy GREMLIN, zanim zostało odrzucone. Zamieni ono schody w korkociąg. Możesz wybrać kierunek obrotu, podczas użycia tego zaklęcia. Stara ranga DEAMON, pozwalająca zatrzymać korkociąg, nie jest już aktywna.",
	["chamdrawabove"] = "To było zaklęcie klasy HERETIC, zanim zostało odrzucone. Zamieni powyższe schody w most zwodzony, pozwalając Ci przejść. Wejście jest niemożliwe, chyba że ktoś aktywuje most z góry. Stara ranga UNBELIEVER nie jest już aktywna i nie jest możliwe otwarcie mostu z dołu.",
	["warp"] = "To było zaklęcie klasy WICKED, zanim zostało odrzucone. Zagnie schody spowrotem do platformy.",

	["chameleonrigevent"] = rig .. "CHAMELEON. Ustawka CHAMELEON, po aktywacji, wybierze losowy efekt ze wszystkich innych ustawek.",
	["chameleonmode"] =  string.format(mode,"CHAMELEON","Ustawka CHAMELEON","losowe zaklęcie z innych trybów"),
	["chameleonrefill"] = overload,
	["chameleonunion"] = union,

	["share"] = "Używając tego zaklęcia, możesz podzielić się Maną z innym graczem. Mana jest przekazywana po jednym punkcie na raz i musisz mieć minimum 2 Many aby to uczynić.",

	--ARCHITECT
	["archpatron"] = "To zaklęcie, jeśli użyte na platformie, stworzy normalne schody. Użyte na schodach, skurczy je.",
	["archarchon"] = "To zaklęcie, jeśli użyte na platformie, stworzy Wrota między platformami. Użyte na schodach, stworzy Wrota między schodami, w wybranym kierunku.",
	["archthief"] = "To zaklęcie, jeśli użyte na platformie, umiejscowi schody. Użyte na schodach, ukradnie je.",
	["archnecro"] = "To zaklęcie, jeśli użyte na platformie, stworzy Podwójne Schody. Użyte na schodach, usunie z nich duszę.",
	["archhacker"] = "To zaklęcie, jeśli użyte na platformie, przywoła przeciwległe schody. Użyte na schodach, zamieni je w Ruchome Schody w wybranym kierunku.",
	["archkeeper"] = "To zaklęcie, jeśli użyte na platformie, naprawi wybrane schody. Użyte na schodach, przesunie lub przekręci je w wybranym kierunku.",
	["archsplicer"] = "To zaklęcie, jeśli użyte na platformie, podzieli przeciwległe schody. Użyte na schodach, połączy je z sąsiadującymi schodami w wybranym kierunku.",
	["archwicked"] = "To zaklęcie, jeśli użyte na platformie, stworzy Energetyczną Ścianę bez mostu. Użyte na schodach, zniszczy je.",
	["archgremlin"] = "To zaklęcie, jeśli użyte na platformie, Zakręci nią w wybranym kierunku. Użyte na schodach również nimi zakręci w wybranym kierunku.",
	["archjoker"] = "To zaklęcie, jeśli użyte na platformie, stworzy Oszukane Schody. Użyte na schodach, wywróci je.",
	["archdrifter"] = "To zaklęcie, jeśli użyte na platformie, zamieni je w Windę. Użyte na schodach zdryfuje je w losowym kierunku.",
	["archspectre"] = "To zaklęcie, jeśli użyte na platformie, stworzy Tymczasowe Schody. Użyte na schodach, zamieni je w formę duchową lub vice versa.",
	["archreaver"] = "To zaklęcie, jeśli użyte na platformie, stworzy Schody Zwierciadlane. Użyte na schodach, zamieni je w Schody Jednokierunkowe w wybranym kierunku.",
	["archheretic"] = "To zaklęcie, jeśli użyte na platformie, przeklnie przediał bez teleportacji gracza lub usunie klątwę. Użyte na schodach, przeklnie je albo usunie klątwę.",

}
local CommonPerksInsertALignment = {
	[1] = "To jest podstawowa ranga %s.",
	[2] = "Będziesz dostawać ekstra Mana, gdy Drony są w trybie %s.",
}
local CommonPerksInsertTimedSpell = {
	[3] = "Jeśli ktoś rzuci zaklęcie %s, twoja Mana zostanie zregenerowana.",
	[7] = "Twoje zaklęcie %s, będzie trwać 50%% dłużej (90 sekund).",
}

module.gui.ranks = {

	["title"] = "TWOJA RANGA",

	--none

	["none_1"] = "Nie wybrałeś klasy!",
	["none_2"] = "Aby rzucać zaklęcia, musisz wybrać klasę!",

	--NEW
	["possessed_1"] = "Zostałeś(aś) zaczarowany(a) Opętaniem!",
	["possessed_3"] = "Opętanie powoduje, że nie możesz rzucać zaklęć ani skakać, a Twoje umiejętności są nieaktywne.",

	["hypnotised_1"] = "Zostałeś(aś) zaczarowany(a) Hipnozą!",
	["hypnotised_3"] = "Hipnoza powoduje, że Twoje sterowanie jest odwrócone!",

	["reflected_1"] = "Zostałeś(aś) zaczarowany(a) Odbiciem!",
	["reflected_3"] = "Odbicie powoduje, że musisz kontrolować Swoją postać z perspektywy Ducha!",

	["findmana"] = "Znajdź Mana, albo Ustawkę Patron, aby się wyzwolić z zaczarowania.",
	["permanent"] = "Tryb Trwały - Ukończ wspinaczkę, albo odwieź sanktuarium aby się wyzwolić z zaczarowania.",

	["architect_1"] = "Teraz jesteś Architektem!",
	["architect_2"] = "Architekci nie mogą zdobywać rang.",
	["architect_3"] = "Krąż wokół wieży, aby powodować chaos!",

	--shared
	["higher"] = "WYŻSZA RANGA ZDOBTA",
	["current"] = "TWOJA AKTUALNA RANGA",
	["lower"] = "RANGA JESCZE NIE ZDOBYTA",

	["more"] = "Potrzebujesz jeszcze %d wejść jako %s, aby zdobyć tę rangę.",
	["done"] = "Masz już wyższą rangę. Efekty niższych rang pozostają aktywne.",
	["max"] = "To jest ostatnia ranga. Zdobyłeś(aś) %d wejść jako %s.",
	["next"] = "Kliknij na strzałkę po prawej stronie, aby sprawdzić wymagania dla następnej rangi.",

	["PATRON"] = {
		[4] = "Możesz teraz tworzyć mosty w dowolnym kierunku.",
		[5] = "Możesz teraz odbudować dowolne nieprzeklęte schody.",
		[6] = "Koszt zaklęcia Przywołanie Kuli wynosi teraz 2 Mana.",
		[8] = "Jeśli skończyła Ci się Mana, możesz teraz podskoczyć na platformie, aby uzyskać 1 Mana.",
		[9] = "Przywołana Kula, będzie się zbliżać dwa razy szybciej.",
	}, 
	["JOKER"] = { 
		[4] = "Schody dyskotekowe nie będą mieć na Ciebie efektu.",
		[5] = "Jesteś w stanie zobaczyć wszystkie niewidzialne schody. Masz również opcję, aby ich nie przywracać.",
		[6] = "Jesteś w stanie rozpoznać pułapki i oszukane schody.",
		[8] = "Możesz teraz spacerować po oszukanych schodach.", 
		[9] = "Dostaniesz 1 Mana za każdym razem, gdy ktoś wpadnie w pułapkę lub wejdzie na oszukane schody.",
	},
	["WICKED"] = {
		[4] = "Możesz chodzić po schodach obby, jakby były normalne.",
		[5] = "Zaklęcie Zniszcz Schody jest teraz darmowe.",
		[6] = "Dostaniesz 1 Mana za każdym razem gdy zniszczysz specjalne schody.",
		[8] = "Masz teraz opcję aby unikać aktywacji schodów typu Ustawka WICKED.",
		[9] = "Możesz teraz niszczyć przeklęte schody.",
	},
	["SPECTRE"] = { 
		[4] = "Dostaniesz 1 Mana extra, gdy zbierzesz Mana za pomocą Ducha.", 
		[5] = "Zaklęcie Sublimacja jest teraz darmowe.",
		[6] = "Możesz ukończyć wspinaczkę dotykając Kuli Końcowej za pomocą Ducha.",
		[8] = "Masz teraz opcję aby unikać aktywacji schodów typu Ustawka SPECTRE.", 
		[9] = "Możesz teraz chodzić po Duchowych Schodach.",
	},
	["KEEPER"] = {
		[4] = "Losowe zaklęcia KEEPER i Ustawki KEEPER, które sam aktywujesz, nigdy nie spowodują ruchu w dół.",
		[5] = "Możesz teraz przesuwać dowolne nieprzeklęte schody.",
		[6] = "Zaklęcie Napraw jest teraz darmowe.", 
		[8] = "Masz teraz opcję, aby unikać aktywacji schodów typu Ustawka KEEPER.",
		[9] = "Możesz teraz naprawiać przeklęte schody i usuwać klątwy z przedziałów.",
	},
	["HACKER"] = { 
		[4] = "Masz teraz opcję, aby uodpornić się na Ruchome Schody.",
		[5] = "Zaklęcie Przeskocz będzie o 50% szybsze.",
		[6] = "Zaklęcie Przeniknij będzie o 50% szybsze.", 
		[8] = "Masz opcję, aby unikać aktywacji schodów typu Ustawka HACKER. (przełącznik wspólny z odpornością na Ruchome Schody)",
		[9] = "Jeśli w pobliżu Kuli Końcowej są wolne przedziały, zaklęcie Usterka zmaterializuje schody w jednym z nich.", 
	},
	["THIEF"] = {
		[4] = "Możesz teraz używać zaklęcia Umiejscowij na schodach.",
		[5] = "Możesz teraz skraść dwa zestawy schodów jednocześnie.",
		[6] = "Możesz teraz skraść dowolne nieprzeklęte schody.",
		[8] = "Jeśli skończyła Ci się Mana, możesz teraz podskoczyć na platformie, aby uzyskać 1 Mana.", 
		[9] = "Możesz teraz skraść trzy zestawy schodów jednocześnie.",
	},
	["ARCHON"] = {
		[4] = "Możesz teraz użyć zaklęcia Usuń Wrota na platformach.",
		[5] = "Zaklęcie Usuń Wrota jest teraz darmowe.",
		[6] = "Wrota nigdy nie przeniosą Cię w dół.",
		[8] = "Możesz teraz tworzyć Wrota na już połączonych schodach.",
		[9] = "Masz teraz opcję, aby uniknać przeniesień w innych kierunkach niż góra.",
	},
	["DRIFTER"] = {
		[4] = "Tworzenie i poruszanie się Wind, będzie szybsze o 50%.",
		[5] = "Możesz teraz obracać dowolnymi nieprzeklętymi schodami i dryfować już zdryfowanymi schodami.",
		[6] = "Możesz teraz dopalić Windy zaklęciami 'Winda' i 'Uniesienie'. Ranka VAGABOND nie dotyczy dopalonych Wind.",
		[8] = "Masz teraz opcję, aby unikać aktywacji schodów typu Ustawka DRIFTER.",
		[9] = "Możesz teraz dwukrotnie dopalić Windy zaklęciami 'Winda' i 'Uniesienie'. Ranka VAGABOND nie dotyczy dopalonych Wind.",
	},
	["HERETIC"] = {
		[4] = "Jeśli skończyła Ci się Mana, dotknij przeklęte schody aby je odczarować i odzyskać 1 Mana.",
		[5] = "Jesteś teraz niewrażliwy na schody typu Ustawka HERETIC.",
		[6] = "Możesz teraz użyć zaklęcia 'Mroczny Skok' na przeklętych przedziałach.",
		[8] = "Zaklęcie Wywołaj i Wywoływacz są teraz w stanie usunąć przeciwległe przeklęte schody.",
		[9] = "Dostaniesz 1 Mana za każdym razem, gdy ktoś zostanie opętany.",
	},
	["SPLICER"] = {
		[4] = "Możesz teraz wyprostowywać schody niepołączone z platformą.",
		[5] = "Możesz teraz prostować schody za darmo.",
		[6] = "Masz teraz opcję, aby unikać aktywacji schodów typu Ustawka SPLICER.",
		[8] = "Możesz teraz łączyć już połączone schody.",
		[9] = "Odzyskasz teraz 1 Mana za każdym razem jak wyprostujesz schody.",
	},
	["REAVER"] = {
		[4] = "Możesz teraz użyć zaklęcia Połącz z Duchem w odwrotnym celu.",
		[5] = "Twoje Poziome Lustra będą trwać 50% dłużej. (15 sekund wielkie, 9 sekund małe)",
		[6] = "Jesteś teraz niewrażliwy na schody typu Ustawka REAVER.",
		[8] = "Użycie zaklęcia Połącz z Duchem wywoła ten sam efekt u pobliskich graczy.",
		[9] = "Dostaniesz bonus prędkości (25%), poruszając się po poziomych lustrach.",
	},
	["NECROMANCER"] = {
		[4] = "Zaklęcia Stwórz Podwójne i Dwoistość ignorują klątwy na drodze Twojego Ducha.",
		[5] = "Jeśli użyjesz zaklęcia Punkt Przywracania na ostatnim poziomie, Kula Końcowa zostanie przywołana do tego punktu.",
		[6] = "Zaklęcie Skopiowania Platformy Ducha usunie klątwy, jeśli będzie musiało.",
		[8] = "Używając zaklęcia Stwórz Podwójne i Dwoistość, możesz unicestwić przeciwległe przeklęte schody.",
		[9] = "Zaklęcie Odzyskaj Manę, przywróci Ci 10 punktów zamiast 6 i 5 punktów zamaist 3 dla graczy blisko Twojego Ducha.",
	},
	["GREMLIN"] = {
		[4] = "Możesz teraz wykryć wszystkie Schody-Pułapki.",
		[5] = "Podskocz na platformie, aby przywołać pobliskie Schody Tramwajowe.",
		[6] = "Jesteś teraz niewrażliwy na schody typu Ustawka GREMLIN.",
		[8] = "Jesteś teraz niewrażliwy na Schody-Pułapki.",
		[9] = "Podskocz na platformie, aby przywołać i naprawić pobliskie Szalone Schody.",
	},
	["MUGGLE"] = { 
		[2] = "Twoja pauza na skoki jest teraz krótsza o 0.125sek.",
		[3] = "Twoja pauza na skoki jest teraz krótsza o 0.25sek.",
		[4] = "Twoja pauza na skoki jest teraz krótsza o 0.375sek.",
		[5] = "Twoja pauza na skoki jest teraz krótsza o 0.5sek.",
		[6] = "Twója prędkość poruszania się jest teraz szybsza o 10%.",
		[7] = "Twója prędkość poruszania się jest teraz szybsza o 20%.",
		[8] = "Twója prędkość poruszania się jest teraz szybsza o 30%.",
		[9] = "Twoja wysokość podskoku jest teraz zwiększona o 20%.",
	},
	["NONE"] = {
		[1] = "NONE nie może zdobywać rang. Podskocz na kolorowych polach transformacji pośrodku mapy, aby zmienić klasę.",
		[2] = "Mówię poważnie, NONE nie ma żadnych bonusów rang.",
		[3] = "Tracisz tylko Swój czas. Mógłbyś(aś) przynajmniej ulepszyć MUGGLE.",
		[4] = "MUGGLE ma bonusy skoku i prędkości, wiesz? NONE nie ma niczego.",
		[5] = "Jeśli naprawdę myślisz, że jest jakiś bonus na końcu, to strasznie nie doceniasz mojego lenistwa.",
		[6] = "A może po prostu lubisz się torturować?",
		[7] = "Gracze na serwerze Discorda kłamią. Nie ma żadnego specjalnego ulepszenia po 50 wejściach.",
		[8] = "Ostatnie ostrzeżenie! Odpuść przed bardzo poważnym zawodem.",
		[9] = "Twój upór jest godny podziwu. Masz teraz opcję całkowitej ochrony przed efektami schodów i możliwość przenikania przez nie.",
	},

	["CHAMELEON"] = { 
		[1] = "To jest Twoja podstawowa ranga CHAMELEON. Bonusy wybranej klasy są nadal aktywne.",
		[2] = "WYJĄTEK! Będziesz dostawać ekstra Mana, TYLKO wtedy gdy drony będą w trybie CHAMELEON.",
		[3] = "Zmiana klasy jest teraz dużo szybsza.",
		[4] = "Twoje dłonie zabłysną na purpurowo podczas rzucania zaklęć, ukrywając Twoje motywy.",
		[5] = "Zaklęcia Stwórz i Stwórz Oszukane będą miały taki sam purpurowy efekt.",
		[6] = "Masz teraz dostęp do 4 zaklęć, odrzuconych podczas tworzenia gry.",
		[7] = "Masz teraz dostęp do kolejnych 2 zaklęć odrzuconych podczas tworzenia gry.",
		[8] = "Zmiana klasy jest teraz natychmiastowa. Możesz też całkiem wyłączyć animację w opcjach, ukrywając zmiany klasy przed innymi graczami.",
		[9] = "Możesz teraz rzucać zaklęcie Ustawka CHAMELEON. (Wymaga Multi Żetonów)",
	},


}


module.gui.multitokens = {

	["info"] = "You need 3 tokens to unlock a spell.",

}

module.gui.feedback = {

	["title"] = "SEND FEEDBACK",
	["prompt"] = "Click here to send a message to the developers! (minimum of 20 characters. We know who you are so please - no spam.)",
	["send"] = "SEND",
	["locked"] = "LOCKED",

}

module.gui.settings = {

	--NEW

	["Gameplay"] = "GAMEPLAY SETTINGS",
	["Interface"] = "INTERFACE SETTINGS",

	["Billboard"] = "Show Your own avatar billboard",
	["Rank"] = "Show Your Overall Rank in the avatar billboard",
	["Morph"] = "Show the morph animation when using Chameleon ranked up to Deceiver or higher",
	["ManaLimit"] = "Reduce Your own Mana capacity for an extra challenge",

	["KChoices"] = "Show direction selection for Keeper, when using move spells",
	["HChoices"] = "Show direction selection for Hacker, when using the escalator spell",
	["AChoices"] = "Show direction selection for Archon, when using gate spells",
	["SChoices"] = "Show direction selection for Splicer, when using splice spells",
	["GChoices"] = "Show direction selection for Gremlin, when using the revolve platform spell and the crazy stairs spell",
	--new
	["CChoices"] = "Show direction selection for Chameleon, when using the One-Way Stairs spell and the corkscrew stairs spell",
	--endnew


	["List"] = "Show animated playerlist rather than standard Roblox Leaderboard",
	["SwitchBack"] = "Auto switch back to basic spells after an executed ultimate spell",
	["SafeCancel"] = "Show confirmation window when cancelling a timed ultimate spell",
	["Multi"] = "Show Multi Token window selection after the climb, when you still have unspent MultiTokens",
	["UISize"] = "Adjust the maximum width of the User Interface (%)"
	--END NEW

}

module.gui.gameover = {}

module.gui.gameover.results = {

	["time"] = "TIME",
	["cTime"] = "%s RECORD", --%s will be replaced by the used class
	["cClimbs"]	= "%s CLIMBS", --%s will be replaced by the used class
	["tokens"] = "%s TOKENS", --%s will be replaced by the used class
	["multitokens"] = "MULTI TOKENS",
	["rank"] = "CURRENT RANK",
	["role"] = "OVERALL RANK",
}

module.gui.gameover.messages = {

	["PATRON"] = {
		"HELP, PROTECT and CREATE",
		"Those noobs need our help",
		"There would be no hope without us Patrons",
		"11 out of 10, on the scale of niceness",
		"Sharing is caring",
		"You can never have too many stairs",
		"There is no I in Team, but there is definitely a Patron",
		"You cannot have a staircase without stairs",
		"Another job well done",
	},
	["JOKER"] = {
		"DECEIVE, CONFUSE and LAUGH",
		"This staircase is a joke",
		"Why so serious?",
		"HA! HA! HA!",
		"Relax and watch them fall",
		"You mad bro?",
		"You know the rules and so do I",
		"It would be boring without me",
		"Fake stairs are real",
	},
	["WICKED"] = {
		"PREVENT, BLOCK and DESTROY",
		"I'm not evil, there are just too many stairs",
		"Those stairs got to go",
		"Watch the world burn",
		"This staircase looks better without stairs",
		"I will destroy your mind, soul and body (and stairs)",
		"1)Make an obby 2)Watch noobs struggle 3)Enjoy",
		"All things die eventually",
		"Clear your mind - but first clear the staircase",
	},
	["SPECTRE"] = {
		"DISAPPEAR, HIDE and TELEPORT",
		"Of course teleporting is safe",
		"You can't catch me",
		"The beauty of ghosted stairs is unparalleled",
		"People falling? Why should I care?",
		"You can solve all your problems with teleporting",
		"Once you start teleporting, you will not be able to stop",
		"At least I'm not teleporting stairs",
		"Keep up you noobs!",
	},
	["MUGGLE"] = {
		"WALK, JUMP and FALL",
		"We did not have those fancy spells in alpha stage",
		"I swear those Drones are rigged",
		"There is always a path",
		"Stairjumping is a talent",
		"My secret? Stop and think",
		"I don't believe in magic",
		"Sometimes you need to wait for a drone - Like in real life",
		"People use spells? Noobs!",
	},
	["CHAMELEON"] = {
		"COPY, IMITATE and SURPRISE",
		"I am too lazy to come up with my own spells",
		"More variety = more fun",
		"Teaming is slow - Morphing is fast",
		"Ability to adjust is the basis of survival",
		"I AM decisive, I just like to change my mind",
		"You mastered a class? I mastered all the classes",
		"One alignment only? Boring!",
		"I like chaos",
	},
	["KEEPER"] = {
		"MOVE, ROTATE and CONTROL",
		"Stop messing up my staircase!",
		"Another mighty success for the Keepers",
		"Mission complete!",
		"I like order",
		"Chaos tamed",
		"I am the only true alignment",
		"One day I will sort out this tower",
		"Fixed stairs = happy stairs",
	},
	["THIEF"] = {
		"\"BORROW\", USE and RETURN",
		"It's called borrowing actually",
		"Flat land is so beautiful",
		"At least I do not steal platforms",
		"Just do not walk on steal rigs, smh",
		"Like did you see me steal anything?",
		"I am like Robin Hood - Steal from the rich and give to myself",
		"It's not like anyone would notice one staircase missing",
		"Stairs redistribution prevents anarchy",
	},
	["HACKER"] = {
		"EXPLOIT, GLITCH and BREAK",
		"Fair play? There's no such thing",
		"Wait! This staircase is not real... Are we living in a simulated Roblox experience?",
		"01000011 01010010 01000001 01011010 01011001 00100000 01010011 01010100 01000001 01001001 01010010 01010011",
		"Have you seen any rules posted anywhere here?",
		"I'm cheating? Everybody here is",
		"I mean few tweaks here and there - Hardly an exploit",
		"Speed is all that matters",
		"Escalators for life",
	},
	["HERETIC"] = {
		"YOU SHALL NOT PASS",
		"Banning black magic is like banning fun",
		"Possess people. Keep the Overmind satiated",
		"Death and decay",
		"Dark ritual complete",
		"We should not restrict ourselves",
		"Get possessed",
		"Choose the dark side - It's easier than Illumination",
		"Why would I care if people get stranded?",
	},
	["ARCHON"] = {
		"OPEN PORTAL, ???, PROFIT",
		"I used to rule this staircase",
		"Plan ahead to succeed",
		"Study hard and you will succeed",
		"Ability to gate stairs is an Art form",
		"I can't using my Archon potar",
		"The cake is a lie",
		"There is a gate for every problem",
		"Confused everyone!",
	},
	["DRIFTER"] = {
		"SURF, RIDE, and GLIDE",
		"Who needs stairs anyway? We're in space!",
		"Fly you fools!",
		"Surf the Solar Wind",
		"There is no down in space - Jump without worry",
		"Drift everything - Jump to victory",
		"Don't stop - Keep drifting",
		"I love to ride platforms",
		"Keep surfing",
	},
	["SPLICER"] = {
		"TWIST, SPLICE and CONNECT",
		"Never go in a straight line for too long",
		"Splice up your life",
		"Other people's mess is Splicer's order",
		"I can totally connect those stairs",
		"Connect with people - nah, CONNECT WITH STAIRS!",
		"My mind is just twisted like that",
		"Split or Splice - that is the question",
		"Thanks Markerquest, you saved me",
		"This staircase is too straight",
	},
	["REAVER"] = {
		"REFLECT, REPLACE and MERGE",
		"Mirrors are just doorways",
		"This staircase is an illusion",
		"You can see your soul in the mirror",
		"Are we watching them, or are they watching us?",
		"Seven years of bad luck. For me or for the other one?",
		"Are the ghosts stuck behind the mirror - or are we?",
		"I can no longer see myself, I see the future",
		"MOM! It's not a phase!!!",
		"Don't sneak up on me like that!",
	},
	["NECROMANCER"] = {
		"FOLLOW, REVIVE and BENEFIT",
		"We aren't actually haunting you, we just wanna be friends",
		"Your soul is MINE!",
		"Follow my ghost. Trust me!",
		"It is safe near my ghost. Why would I lie?",
		"Time to harvest some souls",
		"We just have a bad PR. I blame Hollywood",
		"If death is bad, then Necromancy must be good",
		"I need to collect sou- I mean Mana, I need mana",
		"I am not scared of falling, this is a strategic spell!",
	},
	["GREMLIN"] = {
		"ROTATE, REVOLVE and HYPNOTISE",
		"Come play with me!",
		"You spin me right 'round, baby, right 'round",
		"This staircase is too boring",
		"Let me fix that staircase for you, heheh",
		"Do you like my masterpiece? No? Too bad, I am only starting.",
		"Doctor told me to relax, and this is how I relax.",
		"Joker take some notes. Just kidding, hire me back in the Circus please!",
		"Where did that staircase go?",
		"Wheeeeeeeeeeeeeeeeeeee!!!!!!!",
	},
	["NONE"] = {
		"DON'T, CEASE and REFRAIN",
		"Muggle betrayed us, nothing means nothing.",
		"[insert a message here]",
		"If you don't do anything, you cannot fail.",
		"There is nothing on top of the staircase.",
		"You do realise NONE was just meant to be a bug fix, right?",
		"Jump on a morph to change your alignment. Or not - I'm just a message, not a cop.",
		"This is the proper way to climb stairs.",
		"My legs are killing me.",
		"Walkspeed and Jumppower are overrated.",
		"Technically, I am the first class created in the game.",
	},

}

module.gui.gameover.maxrank ={

	["SAVIOUR"] = "Leave no Noob Behind",
	["IT"] = "Pranking is Living",
	["ANNIHILATOR"] = "Destroy Everything!",
	["AETHER"] = "Enter the Æther Realm",
	["DABSFORLIF"] = "Spells are Overrated",
	["USURPER"] = "I just like all the Spells",
	["ADMIRAL"] = "Order Restored",
	["OUTLAW"] = "Mine, mine all MINE!",
	["ZERO"] = "Rootkit Installed",
	["EXILED"] = "Excommunication",
	["ILLUMINATI"] = "Illuminati Confirmed",
	["STRIDER"] = "I'll take the Elevator",
	["DEATHBRINGER"] = "Rise, Rise, RISE!",
	["OPTIMUS"] = "The Entanglement",
	["ILLUSION"] = "We are ONE",
	["DAEMON"] = "You spin me Round and Round.",
	["BLACK HOLE"] = "The Nothingness", 

}

module.gui.gameover.credits = {

	["crazy"] = "CRAZY",
	["stairs"] = "STAIRS",
	["game"] = "A game by:",
	["models"] = "Models by:",
	["icons"] = "Spell Icons by:",
	["boxes"] = "Skyboxes by:",
	["data"] = "Datastore module by:",
	["translators"] = "TRANSLATORS:",
	["testers"] = "TESTERS:",
	["thanks"] = "SPECIAL THANKS:",
	["music"] = "MUSIC:",


	["climb"] = "climb music",
	["endgame"] = "endgame music",
	["ghost"] = "Ghost Union music",
	["disco"] = "Disco Stairs music",
	["elevator"] = "Elevator music", --drifter platforms
	["crazies"] = "Crazy Stairs music", --gremlin crazy stairs music
	["finish"] = "Thanks for playing!",

}

module.static = {

	["bas_1"] = "BASIC TOWER",
	["bas_2"] = "How do I play?",
	["bas_3"] = "The goal of the game is to reach the top and collect the floating Energy Orb. First choose your alignment (class) by jumping on the glowing pads in the middle of the map.",
	["bas_4"] = "Once happy with the choice, collect floating shapes to refill Mana and climb the stairs. Use your class spell to help you with the climb.",
	["bas_5"] = "How do I cast spells?",
	["bas_6"] = "Every spell has a mana cost that will be required to cast the spell. When you collect enough Mana click on the spell. Your hands will start to glow, indicating a successful cast.",
	["bas_7"] = "After casting, the spell still needs to be executed. All spells are executed by jumping. Depending on the spell, you will need to jump either on platform or stairs. Guide arrows will appear, to help you with the execution.",
	["bas_8"] = "Once you complete the climb, you will receive 3 spell tokens, that will let you unlock one spell. Complete the climb again to unlock more spells. You can't use tokens from one class to unlock a spell from another.",
	["bas_9"] = "How do I cast ultimate spells?",
	["bas_10"] = "First you will need to unlock all basic spells to access the ultimate spells. Ultimate spells do not require unlocking themself, but they use Tokens instead of Mana when cast.",
	["bas_11"] = "Complete the climb enough times to unlock all basic spells. You may want to try to win the race to get extra Tokens. There is also option to purchase tokens. Once unlocked, click leftmost button or press 'C'",
	["bas_12"] = "Some ultimate spells are timed, and do not require execution. Please read more info in the Alignment Guilds to learn more about an ultimate spell, before casting. Cancelling a timed spell will not refund tokens",

	["cla_1"] = "NORMAL TOWER",
	["cla_2"] = "More alignments!",
	["cla_3"] = "In the Normal Tower, in addition to Basic Tower alignments, you may also play as Gremlin, Splicer, Archon, Reaver, Heretic or even as a Muggle with no spells.",
	["cla_4"] = "Those alignments are significantly harder to master than Basic Tower classes, and you may encounter more Crazy Stairs in this tower.",
	["cla_5"] = "Be aware of the Architects!",
	["cla_6"] = "Unlike Basic Tower, Normal Tower includes both VR and game pass Architects.",
	["cla_7"] = "Architect is a special alignment, with an ability to fly. Architects have unlimited Mana and can be a help or a nuisance to other players. Architects are banned from Basic Tower only.",
	["cla_8"] = "Encountering an Architect may be a blessing or a curse, and succesfully dodging Architect will require a maximum knowledge and practice of your preffered alignment skills.",
	["cla_9"] = "Events and Rigs!",
	["cla_10"] = "In the Normal Tower players are allowed to cast Ultimate Events and Rigs.",
	["cla_11"] = "Unlike Basic Tower, all your Ultimate spells are unlocked. You may cast Events that affect the whole staicase, or Rigs that will enchant all stairs with your chosen alignment spell.",
	["cla_12"] = "",

	["pro_1"] = "PRO TOWER",
	["pro_2"] = "Even levels restrictions...",
	["pro_3"] = "In the Pro Tower some platform spells cannot be cast on the even levels. Trap, Create Portal, Vertical Teleport, Spiral Staicase and Random Teleport can only be executed on odd levels.",
	["pro_4"] = "Drifters cannot drift those platforms neither.Affected platforms are marked with the red circle in the middle.",
	["pro_5"] = "Cursed Stairs",
	["pro_6"] = "In the Pro Tower Drones will randomly create Cursed Stairs or turn normal stairs into Cursed ones. There is 20% chance of Cursed Stairs apperance. Guide arrows will not show near Cursed Stairs.",
	["pro_7"] = "Cursed Stairs are immune to most spells. You cannot teleport through them nor use Hacker Blink spell. Furthermore, all spells that would cause Cursed Stairs destruction will not work (like Keeper's Move).",
	["pro_8"] = "Only Heretics and Admirals can restore Cursed Stairs. Purge Event and Restoration will get rid of all cursed stairs too. However Drones will always create new ones in Pro Tower.",
	["pro_9"] = "Cursed Intersections",
	["pro_10"] = "In the Pro Tower Drones will randomly create Cursed Intersections too. When Drone finds an empty Intersection, there is 20% chance of the Curse. Guide Arrows will turn to crosses to mark the intersection.",
	["pro_11"] = "Cursed Intersections prevent all platform spells, that are executed on arrows. You cannot create stairs, links nor teleport through Cursed Intersection.",
	["pro_12"] = "Only Heretics, Admirals, Architects and Drones can restore Cursed Intersections. As with Cursed Stairs, Wicked's Purge Event will remove all Curses, but during regeneration new ones will appear.",

	["inf_1"] = "INFINITE TOWER",
	["inf_2"] = "RACE MANDATORY",
	["inf_3"] = "In the infinite tower, participating in the race is mandatory. Casual players are not allowed to cast spells and will not receive any awards for climbing. Touching the orb will just grant 10 Mana.",
	["inf_4"] = "To 'complete' infinite tower you need to join the race and try to stay on it as long as you can. You will receive rewards (if any) upon elimination.",
	["inf_5"] = "Fallen Drone",
	["inf_6"] = "Unlike basic, normal and pro towers, Fallen Drone has a special task in the infinite tower.",
	["inf_7"] = "Each 'raise interval', Fallen Drone will create 2 new levels. Each even level will be restricted. On top of that, some stairs or intersections may even become cursed.",
	["inf_8"] = "First interval lasts for 20 seconds. Each raise will reduce the interval by half second, until the levels are created faster than they could be climbed.",
	["inf_9"] = "Eraser",
	["inf_10"] = "Eraser is a special force field that will rise together with tower and remove bottom levels. Falling behind the eraser eliminates players from the round. This is similar to rising lava in other games.",
	["inf_11"] = "Much like Fallen Drone, eraser will speed up. It will however raise steadily, rather than removing 2 levels at the same time.",
	["inf_12"] = "Stairs and platforms touched by eraser will vanish. Try to avoid the eraser for as long as you can to ensure victory.",

	["cus_1"] = "CUSTOM TOWER",
	["cus_2"] = "YOU DECIDE!",
	["cus_3"] = "In custom tower you can adjust any tower settings to your liking.",
	["cus_4"] = "Rewards in Custom Tower are halved. You will get 1 token each 12 levels and qualifying climb each 30 levels.",
	["cus_5"] = "Tower Settings",
	["cus_6"] = "By changing the tower settings you can have it your way. Choose levels, restrict even levels or even set the tower to the infinite mode.",
	["cus_7"] = "Only server owner can adjust the settings.",
	["cus_8"] = "",
	["cus_9"] = "Drone Settings",
	["cus_10"] = "You can also change the small drone setting. Adjust the max count, the min count or even disable them altoghether.",
	["cus_11"] = "",
	["cus_12"] = "",

	["vr_1"] = "VIRTUAL REALITY",
	["vr_2"] = "Architect in VR mode",
	["vr_3"] = "Unlike regular players, Architects do not need to ascend the staircase. Your goal is to help or troll other players that are climbing the tower.",
	["vr_4"] = "The choice is yours. Will you be a menace or a saviour? Or do you simply want to mess around? Have fun!",
	["vr_5"] = "How do I navigate?",
	["vr_6"] = "Use your left thumbstick to move forward or backward. Tilting the left thumbstick sideways will make you move left and right instead.",
	["vr_7"] = "Use your right thumbstick to move up or down. Tilting the right thubmstick left or right will result in 'snap' turning of the camera.",
	["vr_8"] = "Try to stay outside of the staircase for better view and ease of targeting.",
	["vr_9"] = "How do I cast spells?",
	["vr_10"] = "To cast a spell, squeeze magic orb with the grip button. Laser pointer will appear that will help you target stairs and platforms for spell execution.",
	["vr_11"] = "Execute the spell with the trigger button, while still holding the grip button. Each alignment in VR has two spells. One platform and one stairs spell. Depending on the target, a proper spell will be chosen.",
	["vr_12"] = "To change an alignment in the VR mode, press and hold the trigger button, without the grip button. You can then change alignment with the corresponding hand's thumbstick.",

	["home_1"] = "MUGGLE'S HOME",
	["home_2"] = "OUR MOTTO:\nWALK\nJUMP\nAND\nFALL",
	["home_3"] = "PROS:\nWalkspeed and jump power bonus at higher ranks\nBragging rights\nCONS:\nNo spells\nGets stuck easily",
	["home_4"] = "'We did not have those fancy spells in alpha stage!'\nour founder's quote",

	["oasis_1"] = "CHAMELEON'S OASIS",
	["oasis_2"] = "OUR MOTTO:\nCOPY\nIMITATE\nAND\nSURPRISE",
	["oasis_3"] = "PROS:\nCan change alignments anywhere, anytime\nCONS:\nCosts Robux\nRanking up all classes takes time",
	["oasis_4"] = "'I am too lazy to come up with my own spells.'\nour founder's quote",

	["nexus_1"] = "HERETIC'S NEXUS",
	["nexus_2"] = "OUR MOTTO:\nYOU\nSHALL\nNOT\nPASS",
	["nexus_3"] = "PROS:\nBest in pro tower\nCannot be stopped\nCONS:\nTeaming is tricky\nMana hungry",
	["nexus_4"] = "'Banning black magic is like banning fun.'\nour founder's quote",

	["guild_1"] = "THIEF'S GUILD",
	["guild_2"] = "OUR MOTTO:\nBORROW\nUSE\nAND\nRETURN",
	["guild_3"] = "PROS:\nMana efficient\nVersatile\nCONS:\nNeeds to steal stairs\nCannot destroy crossing stairs",
	["guild_4"] = "'It's called borrowing actually.'\nour founder's quote",

	["nether_1"] = "SPECTRE'S NETHER",
	["nether_2"] = "OUR MOTTO:\nDISAPPEAR\nHIDE\nAND\nTELEPORT",
	["nether_3"] = "PROS:\nFast spells\nPerfect for solo play\nCONS:\nCosts Robux\nNot recommended for teams",
	["nether_4"] = "'Of course teleporting is safe.'\nour founder's quote (MIA)",

	["study_1"] = "ARCHON'S STUDY",
	["study_2"] = "OUR MOTTO:\nOPEN\nPORTAL\n???\nPROFIT",
	["study_3"] = "PROS:\nUseful Rig\nConfuses opponents\nCONS:\nHardest to learn\nRequires planning",
	["study_4"] = "'I used to rule this staircase.'\nour founder's quote",

	["haven_1"] = "PATRON'S HAVEN",
	["haven_2"] = "OUR MOTTO:\nHELP\nPROTECT\nAND\nCREATE",
	["haven_3"] = "PROS:\nEasiest to learn\nTeam player\nCONS:\nUses a lot of Mana\nMay attract leechers",
	["haven_4"] = "'Those noobs need our help!'\nour founder's quote",

	["shelter_1"] = "DRIFTER'S SHELTER",
	["shelter_2"] = "OUR MOTTO:\nSURF\nRIDE\nAND\nGLIDE",
	["shelter_3"] = "PROS:\nVersatile\nTeam player\nCONS:\nRequires some parkour skills\nTricky in pro towers",
	["shelter_4"] = "'Who needs stairs anyway? We're in space!'\nour founder's quote",

	["circus_1"] = "JOKER'S CIRCUS",
	["circus_2"] = "OUR MOTTO:\nDECEIVE\nCONFUSE\nAND\nLAUGH",
	["circus_3"] = "PROS:\nMade for trolling\nFlips are very useful\nCONS:\nExpensive spells\nYou may ruin friendships",
	["circus_4"] = "'This staircase is a joke.'\nour founder's quote",

	["base_1"] = "KEEPER'S BASE",
	["base_2"] = "OUR MOTTO:\nMOVE\nROTATE\nAND\nCONTROL",
	["base_3"] = "PROS:\nCan restore stairs\nCan reuse stairs\nCONS:\nRequires parkour to use correctly\nUseless without stairs",
	["base_4"] = "'Stop messing up my staircase!'\nour founder's quote",

	["chamber_1"] = "WICKED'S CHAMBER",
	["chamber_2"] = "OUR MOTTO:\nPREVENT\nBLOCK\nAND\nDESTROY",
	["chamber_3"] = "PROS:\nCan destroy any stairs\nCan purge whole staircase\nCONS:\nOver-reliant on stairs",
	["chamber_4"] = "'I'm not evil, there are just too many stairs.'\nour founder's quote",

	["backdoor_1"] = "HACKER'S BACKDOOR",
	["backdoor_2"] = "OUR MOTTO:\nEXPLOIT\nGLITCH\nAND\nBREAK",
	["backdoor_3"] = "PROS:\nFastest alignment\nHard to follow\nCONS:\nOver-reliant on stairs\nUseless in teams",
	["backdoor_4"] = "'Fair play? There's no such thing.'\nour founder's quote",

	["hub_1"] = "SPLICER'S HUB",
	["hub_2"] = "OUR MOTTO:\nTWIST\nSPLICE\nAND\nCONNECT",
	["hub_3"] = "PROS:\nVersatile\nGood in teams\nCONS:\nBit confusing.\nTakes time to learn",
	["hub_4"] = "'Never go in a straight line for too long.'\nour founder's quote",

	["shack_1"] = "GREMLIN'S SHACK",
	["shack_2"] = "OUR MOTTO:\nROTATE\nREVOLVE\nAND\nHYPNOTISE",
	["shack_3"] = "PROS:\nNo pros\nSeriously, don't use\nCONS:\nEveryone will hate you.\nEVERYONE",
	["shack_4"] = "'Come play with me.'\nour founder's quote",

	["mirror_1"] = "REAVER'S MIRROR",
	["mirror_2"] = "OUR MOTTO:\nREFLECT\nREPLACE\nAND\nMERGE",
	["mirror_3"] = "PROS:\nMirrors can be used by other players\nCONS:\nMerge and unmerge mechanic may be confusing.",
	["mirror_4"] = "'Mirrors are just doorways.'\nour founder's quote",

	["grave_1"] = "NECROMANCER'S GRAVE",
	["grave_2"] = "OUR MOTTO:\nFOLLOW\nREVIVE\nAND\nBENEFIT",
	["grave_3"] = "PROS:\nWorks well if other players follow your ghost.\nSpells help you and others as well.\nCONS:\nHeaviest alignment on mana.\nDifficult to get used to watching your ghost.",
	["grave_4"] = "'We aren't actually haunting you, we just wanna be friends.'\nour founder's quote",

	--NEW (architect)
	["studio_1"] = "ARCHITECT'S STUDIO",
	["studio_2"] = "OUR MOTTO:\nDESIGN\nIMPLEMENT\nAND\nTEST",
	["studio_3"] = "PROS:\nAbility to Fly\nDoes not use Mana\nCONS:\nCost Robux\nCannot acquire climbs",
	["studio_4"] = "'Now I rule this staircase!'\nour founder's quote",

	["not_available"] = "NOT AVAILABLE IN THE BASIC TOWER",
	--END NEW

	--SHARED
	["leader_pro"] = "Pro Tower counts as 2 climbs",	
	["leader_update"] = "Update in: ",	
	["leader_updating"] = "Updating...",	
	["leader_rank"] = "RANK",
	["leader_req"] = "CLIMBS REQ",
	["leader_off"] = "Custom tower does not support leaderboards.",

	--OVERALL
	["over_title"] = "OVERALL RANKS",
	["over_desc"] = "Each acquired rank adds 1 point",
	["over_rank"] = "RANK",
	["over_req"] = "POINTS REQ",
	["emperor_req"] = "* Requires Chameleon OR Spectre",
	["overmind_req"] = "** Requires Chameleon AND Spectre",
	["over_prefix"] = "PREFIX",
	["over_passes"] = "GAME PASSES\nREQUIRED",
	["over_notgroup"] = "OLIVE COLOR - not in group",
	["over_group"] = "TEAL COLOR - in the group",
	["over_mod"] = "MODERATOR - player is a moderator",
	["over_admin"] = "ADMIN - player is an admin", -- pwease sleazel uwu
	["over_owner"] = "PRANK ME - Game creator (sleazel)",

	--OTHER
	["muggle_lead"] = "HASTY MUGGLES",
	["muggle_ranks"] = "MUGGLE RANKS",

	["hacker_lead"] = "ENCRYPTED HACKERS",
	["hacker_ranks"] = "HACKER RANKS",

	["wicked_lead"] = "VIOLENT WICKEDS",
	["wicked_ranks"] = "WICKED RANKS",

	["keeper_lead"] = "PREPARED KEEPERS",
	["keeper_ranks"] = "KEEPER RANKS",

	["joker_lead"] = "CRAZY JOKERS",
	["joker_ranks"] = "JOKER RANKS",

	["drifter_lead"] = "RAPID DRIFTERS",
	["drifter_ranks"] = "DRIFTER RANKS",

	["patron_lead"] = "NOBLE PATRONS",
	["patron_ranks"] = "PATRON RANKS",

	["archon_lead"] = "AGILE ARCHONS",
	["archon_ranks"] = "ARCHON RANKS",

	["spectre_lead"] = "FLYING SPECTRES",
	["spectre_ranks"] = "SPECTRE RANKS",

	["thief_lead"] = "STEALTHY THIEVES",
	["thief_ranks"] = "THIEF RANKS",

	["heretic_lead"] = "RUTHLESS HERETICS",
	["heretic_ranks"] = "HERETIC RANKS",

	["necromancer_lead"] = "UNDEAD NECROMANCERS",
	["necromancer_ranks"] = "NECROMANCER RANKS",

	["splicer_lead"] = "TWISTED SPLICERS",
	["splicer_ranks"] = "SPLICER RANKS",

	["reaver_lead"] = "REFLECTED REAVERS",
	["reaver_ranks"] = "REAVER RANKS",

	["gremlin_lead"] = "LUCKY GREMLINS",
	["gremlin_ranks"] = "GREMLIN RANKS",

	["chameleon_lead"] = "SWIFT CHAMELEONS",
	["chameleon_ranks"] = "CHAMELEON RANKS",

	["dailies"] = "TODAY'S RECORDS",
	["most_climbs"] = "MOST CLIMBS",
	["most_wins"] = "MOST RACE WINS", 

}

--TUTORIAL (new)
module.tutorial = {


	["tut_big_1"] = "Welcome to Crazy Stairs!",
	["tut_big_2"] = "First, learn how to morph. Jump on this pad to morph to Patron!",
	["tut_big_3"] = "Patrons can create stairs, but you will need mana to cast spells. Here is some Mana for You.",
	["tut_big_4"] = "You can create stairs with this spell. Click on the corresponding button on the bottom of your screen.",
	["tut_big_5"] = "All spells need to be executed by jumping.",
	["tut_big_6"] = "Cool huh? Now morph to Joker. Jokers can flip stairs.",
	["tut_big_7"] = "Collect this Mana:",
	["tut_big_8"] = "You can flip stairs with this spell.",
	["tut_big_9"] = "Some spells need to be executed on stairs.",
	["tut_big_10"] = "Now morph to Keeper. Keepers can move stairs around.",
	["tut_big_11"] = "Collect this Mana:",
	["tut_big_12"] = "You can move stairs with this spell.",
	["tut_big_13"] = "Jump on the forward arrow to move stairs.",
	["tut_big_14"] = "Now morph to Wicked. Wickeds can destroy stairs.",
	["tut_big_15"] = "You will encounter many blocking stairs in this game.",
	["tut_big_16"] = "Use this spell to destroy blocking stairs.",
	["tut_big_17"] = "You can destroy above stairs, by jumping on below ones.",
	["tut_big_18"] = "Now morph to Hacker. Hackers can teleport.",
	["tut_big_19"] = "Collect this Mana:",
	["tut_big_20"] = "Use this spell to teleport across platforms.",
	["tut_big_21"] = "Jump on arrow to teleport.",
	["tut_big_22"] = "You need to get to this orb at the top of the staircase to win. Good luck!",

	["tut_select"] = "Select this spell.",

	["tut_small_init"] = "Jump to spawn tutorial",
	["tut_small_morph"] = "Jump to morph",
	["tut_small_collect"] = "Collect Mana",
	["tut_small_arrow"] = "Jump on arrow",
	["tut_small_stairs"] = "Jump on stairs",
	["tut_small_pellet"] = "Collect the Orb",
	--end new

}

module.where = {

	["platform"] = "Must be executed on platform. Won't work on bottom nor even levels in pro towers.",
	["arrow"] = "Must be executed on platform's arrows.",
	["stairs"] = "Must be executed on stairs.",
	["above"] = "Must be executed on below stairs, to affect the above stairs. Works on links too.",
	["dynamic"] = "May affect both below and above stairs.",
	["both"] = "Can be executed on either platform's arrows or stairs.",
	["both2"] = "Can be executed on either platform or stairs.",
	["both3"] = "Can be executed on platform's arrows or stairs on higher ranks.",
	["anywhere"] = "Can be executed anywhere.",
	["nowhere"] = "This spell does not require an execution.",

}

module.guide = {

	--arrows
	["arrow"] = {
		["through"] = "Can be executed on an empty intersection or through non-blocking stairs",
		["link"] = "Can be executed on an empty intersection or through non-blocking stairs. Rank up to Creator to cast Link in any direction.",
		["superforced"] = "Can be executed on an empty intersection, or through crossing stairs. Rank up to Banished to demolish crossing cursed stairs.",
		--new
		["superforcednecro"] = "Can be executed on an empty intersection, or through crossing stairs. Rank up to Lich to demolish crossing cursed stairs.",
		--end new
		["flicker"] = "Can be executed on an empty intersection. Rank up to Infidel to execute on a cursed intersection.",
		["any"] = "Can be executed on any un-cursed intersection.",
		["wall"] = "Can be executed on any un-cursed intersection, without a Wall or Gate in the way.",
		["forced"] = "Can be executed on an empty intersection, or through un-cursed crossing stairs.",
		["halfsoft"] = "Can be executed on an empty intersection, or through un-cursed crossing stairs on higher ranks.",
		["soft"] = "Can be executed on an empty intersection only.",
		["soft2"] = "Can be executed on an empty intersection. Ranked up Thieves can cast this spell on normal or rigged stairs.",
		["hack"] = "Can be executed on an intersection with any un-cursed crossing stairs only.",
		["sidepass"] = "Can be executed on any un-cursed intersection without a Bypass yet.",
	},

	["platform"]= {


		--platform
		["middle"] = "This spell has no special requirements.",
		["diag"] = "Can be executed in both inner and outer diagonal directions.",
		["outer"] = "Can be executed in perpendicular outer directions only.",
		["centre"] = "This spell will demolish any small mirrors already on the current level, but not the big one.",
		["inner"] = "Can be executed in inner diagonal directions only, without a link yet.",
		["prevolve"] = "Can be executed in both clockwise and counterclockwise directions.",
		["top"] = "Can be exectued on top platforms only.",
	},

	["stairs"] ={

		["cursed"] = "Can be exectued on normal, rigged or cursed stairs.",
		["all"] = "Can be executed on any stairs. Rank up to Annihilator to destroy cursed stairs.",
		["steal"] = "Can be executed on normal or rigged stairs. Rank up to Hijacker to steal any un-cursed stairs.",
		["onedirection"] = "Can be executed on normal or rigged stairs. Rank up to Controller to move any un-cursed stairs.",
		["straight"] = "Can be executed on normal or rigged stairs. Rank up to Controller to move any un-cursed stairs.",
		["rotate"] = "Can be executed on normal or rigged stairs. Rank up to Controller to move any un-cursed stairs.",
		["rebuild"] = "Can be executed on normal or rigged stairs. Rank up to Protector to rebuild any un-cursed stairs.",
		["flip"]= "Can be executed on normal, flipped or rigged stairs.",
		["gate"] = "Can be executed on normal or rigged stairs. Rank up to Prodigy to override gates.",
		["gatestr"] = "Can be executed on normal or rigged stairs. Rank up to Prodigy to override gates",
		["gaterot"] = "Can be executed on normal or rigged stairs. Rank up to Prodigy to override gates",
		["twist"] = "Can be executed on normal or rigged stairs. Rank up to Transformer to override splices.",
		["twiststr"] = "Can be executed on normal or rigged stairs. Rank up to Transformer to override splices.",
		["twistrot"] = "Can be executed on normal or rigged stairs. Rank up to Transformer to override splices.",
		["spin"] = "Can be executed on normal or rigged stairs. Rank up to Nomad to spin any un-cursed stairs.",
		["drift"] = "Can be executed on normal or rigged stairs. Rank up to Nomad to drift already drifted stairs.",
		["escalator"] = "Can be executed on normal or rigged stairs only.",
		["oneway"] = "Can be executed on normal or rigged stairs only.",
		["revolve"] = "Can be executed on normal or rigged stairs only.",
		["normalrig"] = "Can be executed on normal or rigged stairs only.",
		["corkscrew"] = "Can be executed on normal or rigged stairs only."

	},

	["above"] = {

		["cursed"] = "Can be exectued below normal, rigged or cursed stairs.",
		["all"] = "Can be executed below any stairs. Rank up to Annihilator to destroy above cursed stairs.",
		["steal"] = "Can be executed below normal or rigged stairs. Rank up to Hijacker to steal any above un-cursed stairs.",
		["flip"]= "Can be executed below normal, flipped or rigged stairs.",
		["onedirection"] = "Can be executed below normal or rigged stairs. Rank up to Controller to move any above un-cursed stairs.",
		["slide"] = "This spell lets you bypass any un-cursed blocking stairs.",
		["normalrig"] = "Can be executed below normal or rigged stairs only.",

	},

	["dynamic"] = {
		--hack, twister, bender and flipper
		['flip'] = "Can be executed on or below normal, flipped or rigged stairs. If above execution fails for any reason, below stairs will be affected instead.",
		['normalrig'] = "Can be executed on or below any normal or rigged stairs. Spell will be applied to both above and below stairs.",
		['slide'] = "Can be executed on normal or rigged stairs. If there are blocking un-cursed stairs above, they will be removed.",
	},

	["both"] = {
		['restore'] = "Can be executed on any stairs or on platform's arrow with any adjacent stairs. Rank up to Admiral to restore cursed stairs.",
		['deltwists'] = "Can be executed on twisted stairs only or on platform's arrow with adjacent twisted stairs. Rank up to Combiner to restore de-attached stairs from platform.",
		['ghosted'] = "Can be executed on normal, rigged or ghosted stairs or on platfrom's arrow with adjacent normal, rigged or ghosted stairs.",

		["flatten"] = "Can be executed on an intersection with normal or rigged opposite stairs. Can be executed on stairs too.",
		--NEW
		["archpatron"] = "Patron's Create Stairs (when used on arrows) or Shrink Stairs (when used on stairs)",
		["archarchon"] = "Archon's Platform Gate (when used on arrows) or Gate Stairs (when used on stairs)",
		["archthief"] = "Thief's Place Stairs (when used on arrows) or Steal Stairs (when used on stairs)",
		["archnecro"] = "Necromancer's Create Dual Stairs (when used on arrows) or Undead Stairs (when used on stairs)",
		["archhacker"] = "Hacker's Hack-In Stairs (when used on arrows) or Escalator (when used on stairs)",
		["archkeeper"] = "Keeper's Restore Stairs (when used on arrows) or Move/Rotate Stairs (when used on stairs)",
		["archsplicer"] = "Splicer's Split Opposite Stairs (when used on arrows) or Twist Stairs (when used on stairs)",
		["archwicked"] = "Wicked's Wall without a Link (when used on arrows) or Destroy Stairs (when used on stairs)",
		["archjoker"] = "Joker's Create Fake Stairs (when used on arrows) or Flip/Unflip Stairs (when used on stairs)",
		["archspectre"] = "Spectre's Create Phantom Stairs (when used on arrows) or Ghost/UnGhost Stairs (when used on stairs)",
		["archreaver"] = "Reaver's Create Mirrored Stairs (when used on arrows) or One-Way Stairs (when used on stairs)",
		["archheretic"] = "Heretic's Curse Intersection without Flicker (when used on arrows) or Curse/unCurse Stairs (when used on stairs)",

	},

	['both2'] = {
		['delsplits'] = "Can be excuted on gated stairs only. Rank up to Disciple to use this spell to remove Platform's gates.",

		["archgremlin"] = "Gremlin's Revolve Platform (when used on platform) or Revolve Stairs (when used on stairs)",
		["archdrifter"] = "Drifter's Elevator (when used on platform) or Random Drift Stairs (when used on stairs)",
	},
	['both3'] = {
		["soft2"] = "Can be executed on an empty intersection only. Rank up to cast this spell on Normal or Rigged stairs too."
	},

	['anywhere'] = {
		['anywhere'] = "This spell can be executed anywhere.",
	},

	["nowhere"] = {
		['slide'] = "This spell does not require an execution.",

	},

}



module.spells.manacosts = {
	"0 Mana",
	"1 Mana",
	"2 Mana",
	"3 Mana",
	"4 Mana", 
	"0 Mana + stairs",
	"1 Mana + stairs",
	"2 Mana + stairs",
	"3 Mana + stairs", 
	"", 
	"10 Mana" 
}

module.spells.tokencosts = {

	"1 Token",
	"2 Tokens",
	"3 Tokens",

	["chameleonrigevent"] = "2 Multi Tokens",
	["unlock"] = "(unlock for 3 tokens)",
}

module.serverfeedback = {

	--failed spell (local)
	["nomana"] = "Not enough Mana!",
	["notokens"] = "Not enough tokens!",
	["coolwait"] = "You can't cast rigs and events now, please wait.",
	["nomirror"] = "You need to be joined with ghost to walk on mirrors.",
	--new
	["noreflected"] = "This spell cannot be used when you are Reflected.",
	["noflyarch"] = "You cannot fly as Architect when Possessed, Hypnotized or Reflected.",
	["noflyarchperm"] = "You cannot fly as Architect when Possessed, Hypnotized or Reflected.",
	["noblackhole"] = "You cannot use Black Hole perk when Possessed, Hypnotized or Reflected.",
	["noblackholeperm"] = "You cannot use Black Hole perk when Possessed, Hypnotized or Reflected.",
	--end new
	["regenused"] = "Regen already used during this climb.",

	--failed spell (server)
	["unknown"] = "Unknown issue.", --this should not show for normal players, only exploiters
	["lockedspell"] = "This spell is locked!",
	["possessed"] = "You can't use spells while possessed.",
	["spelllock"] = "You cannot cast spells now",
	["nothere"] = "You can't use this spell in the tutorial.",
	["onlyracers"] = "Only racing players can cast spells.",
	["cancelfirst"] = "You need to cancel current spell first...",
	["stashfull"] = "Your stairs stash is full.",
	["stashempty"] = "You have to steal stairs before casting this spell.",
	["ultwait"] = "Another ultimate spell is in progress. Please wait.",
	["notdefault"] = "Drones need to be back in default mode first. Please wait.",
	["noreshuffle"] = "Choose reshuffle mode first!",
	["oneoverload"] = "You can't have multiple Mana Overloads active.",
	["cursed"] = "These stairs are cursed!",
	["cursed2"] = "Cursed stairs are in the way!",
	["blocked"] = "This intersection is cursed.",
	["locked"] = "These stairs are locked.",
	["platformlocked"] = "Target platform is locked.",
	["normalrig"] = "This spell works only on normal or rigged stairs.",
	["noway"] = "Stairs are in the way. (might be invisible)",
	["noway2"] = "Crossing stairs are in the way. (might be invisible)",
	["noplatform"] = "No platform found in that direction.",
	--NEW
	["nopass"] = "This spell can only be cast on the edge of the staircase.",
	--END NEW
	["pass"] = "Pass is already here.",
	["link"] = "Link is already here.",
	["noblink"] = "You can only blink through blocking stairs.",
	["noblink2"] = "You cannot blink on stairs disconnected from the above stairs.",
	["noflip"] = "Only normal, flipped or rigged stairs can be flipped.",
	["nothingtocopy"] = "No staircases are available to copy for you nor your ghost.",
	["wrongdirection"] = "You cannot cast this spell in that direction.",
	["notfound"] = "Stairs not found.",
	["nocursedblink"] = "You can't blink around cursed stairs.",
	["nostairs"] = "There are no stairs here.",
	["noground"] = "This spell cannot be cast on the ground level.",
	["oddonly"] = "This spell cannot be cast on this level.",
	["noabove"] = "No stairs found directly above.",
	["lock"] = "You cannot cast spells now",
	--["outdrift"] = "Outside drift can only be created on the outer platforms.", --removed
	["cantgate"] = "This direction is blocked.",
	["wall"] = "Wall is already here.",
	["nocurse"] = "Only normal, cursed or rigged stairs can be cursed/uncursed.",
	["nogate"] = "These stairs are not gated.",
	--NEW
	["noghost"] = "This spell only works on normal, rigged and ghosted stairs.",
	["wrongplace"] = "Other stairs must be in the game area.",
	["archrace"] = "Architects cannot race!",
	["toolate"] = "A race is already in progress, try again later.",
	["blockedplit"] = "Target intersection is cursed.",
	--END NEW
	["cursedtarget"] = "There are Cursed Stairs in that destination.",
	["lockedother"] = "Cannot create stairs yet, other stairs are locked.",
	["failedgate"] = "Split creation has failed.",
	["notwist"] = "Those stairs are not twisted.",
	["wrongmove"] = "Stairs cannot be moved out of game area.",
	["wrongspiralmove"] = "Spiral stairs cannot be moved into the game area.",
	["blockedmove"] = "Can't move stairs, target intersection is cursed.",
	["lockedmove"] = "Cannot move stairs yet, blocking stairs are locked.",
	["normal"] = "These stairs are normal.",
	["lockedinter"] = "This intersection is locked.",
	["toponly"] = "The 'Call the Orb' spell can only be cast on the top level.",
	["duplicatemirror"] = "There is already a mirror on this level.",
	["norestore"] = "Thief bypasses and spirals cannot be restored.",

	--higher rank required
	["admiral2"] = "Rank up to Admiral to uncurse Stairs.",
	["admiral"] = "Rank up to Admiral to uncurse intersections.",
	["infidel"] = "Rank up to Infidel to flicker on cursed intersection.",
	["banished"] = "Rank up to Banished, to destroy crossing Cursed Stairs.",
	["annihilator"] = "Rank up to Annihilator to destroy Cursed Stairs.",
	["disciple"] = "Rank up to Disciple to destroy Platform Splits.",

	--NEW
	["nomad1"] = "Rank up to Nomad to spin any uncursed stairs.",
	["nomad2"] = "Rank up to Nomad to drift already drifted stairs.",
	--END NEW
	["prodigy"] = "Rank up to Prodigy, to override Gates.",
	["traveller"] = "Rank up to Traveller to boost Elevators.",
	["controller"] = "Rank up to Controller, to move any uncursed stairs.",--*
	["replica"] = "Rank up to Replica, to use this spell to unmerge.",--*
	--NEW
	["skeleton"] = "Rank up to Skeleton to remove curses while using this spell.",
	--END NEW
	["hijacker"] = "Rank up to Hijacker to steal any uncursed stairs.",
	["transformer"] = "Rank up to Transformer to splice already spliced stairs.",
	["strider"] = "Rank up to Strider to double boost UP DRIFTS.",
	["lich"] = "Rank up to Lich to demolish crossing cursed stairs.",
	--new for 4.4
	["creator"] = "Rank up to Creator to cast links in any direction.",
	["protector"] = "Rank up to Protector to rebuild any uncursed stairs.",
	["robber"] = "Rank up to Robber to cast this spell on stairs.",


	--rig activation
	["keeperrig"] = "Stairs are moving!",
	["hackerrig"] = "Stairs have glitched!",
	["jokerrig"] = "Stairs have flipped!",
	["wickedrig"] = "Stairs are collapsing!",
	["spectrerig"] = "Stairs have ghosted!",
	["notspectrerig"] = "Stairs have NOT ghosted!",
	["patronrig"] = "You have received 1 Mana, courtesy of %s!",
	["thiefrig"] = "%s has stolen 1 Mana!",
	["mythiefrig"] = "You have stolen 1 mana from %s",
	["notthiefrig"] = "%s is no longer a thief - no mana stolen.",
	["leftthiefrig"] = "Thief has left the game -  no mana stolen.",
	["hereticrig"] = "You have been possessed!",
	["archonrig"] = "Phase teleport!",
	["drifterrig"] = "Stairs are spinning!",
	["splicerrig"] = "Stairs are twisting!",
	["necrorig"] = "Stairs are fading!",
	["reaverrig"] = "You have been reflected!",
	["gremlinrig"] = "You have been hypnotised!",
	["reveal"] = "You have revealed invisible stairs!",

	--drifer lifts
	["boosted"] = "Drift boosted!",
	["noboost"] = "Cannot boost, no more platforms above.",
	["noupplatform"] = "Cannot boost, no more platforms above.",

	--mana overload
	["overstarted"] = "You have activated Mana Overload!",
	["overended"] = "Mana Overload ended.",

	--mana share
	["2minshare"] = "At least 2 mana required...",
	["noshare"] = "No nearby players to receive mana...",
	["noinf"] = "You cannot share infinite mana!",
	["toomuch"] = "%s has maximum Mana!",
	["shared"] = "Mana shared with %s!",
	["received"] = "%s has shared some Mana with you!",

	--prompts
	--["scancel"] = "Cancel your spell to change alignments.", --removed
	["morph"] = "Jump here to become %s!",
	["race"] = "Jump here to intiate a new race.",
	["norace"] = "Race is automatic in the infinite mode.",

	--misc
	["secret"] = "Secret found!",
	["unlocked"] = "Spell unlocked!",

	--chameleon exceptions	
	["chamtutorial"] = "You can't use CHAMELEON in the tutorial!",
	["champossessed"] = "You can't use chameleon while possessed.",
	["chamhypnotised"] = "You can't use chameleon while hypnotised.",
	["chamreflected"] = "You can't use chameleon while reflected.",
	--["chamspell"] = "Please execute or cancel current spell first.", --removed
	["bannedclass"] = "%s cannot be used in the Basic Tower.",

	["nocode"] = "Please enter the code first.",
	["invalid"] = "This code is invalid.",
	["old"] = "This code is no longer active.",
	["basic_arch"] = "You cannot claim free Architect demo in the Basic Tower.",
	["accepted"] = "Code accepted.",

	--free demos
	["tryspectre"] = "Spectre unlocked for 10 minutes! Do not leave server.",
	["endspectre"] = "Spectre demo will end in 1 minute!",
	["trycham"] = "Chameleon unlocked for 10 minutes! Do not leave server.",
	["new20pass"] = "Mana limit increased!",
	["newchampass"] = "You can now change alignment during climb!",
	--NEW
	["newarchpass"] = "You can now become an ARCHITECT!",
	["tryarch"] = "Non-VR Architect unlocked for 10 minutes! Do not leave server.",
	["endarch"] = "Non-VR Architect demo will end in 1 minute!",
	--END NEW
	["newspectrepass"] = "You can now become a SPECTRE!",
	["endcham"] = "Chameleon demo will end in 1 minute!",
	["trymana"] = "Bigger storage unlocked for 10 minutes! Do not leave server.",
	["endmana"] = "Bigger storage demo will end in 1 minute!",


	["used"] = "Code has been used already.",
	["tooshort"] = "Your message was too short and not sent.",
	["sent"] = "Your message was sent successfully, thank you.",

	--NEW 
	["noobteleport"] = "Complete the tutorial to be able to switch towers!",
	["noobchameleon"] = "Complete the tutorial to be able to use Chameleon!",

	--GIFTING
	['notingame'] = "Player has left the game, you cannot give the game pass!",
	['alreadyowns'] = "Player already owns this game pass.",
	['gotit'] = "You have received %s game pass, courtesy of %s",
	['given'] = "%s has received %s game pass!",
	--END NEW

	--custom tower feedbacks
	["notinrace"] = "You cannot switch to infinite mode during a race!",
	["notinreg"] = "You cannot switch the infinite mode during a regeneration!",
	["infinite"] = "Server is now in the infinite mode!",
	["classic"] = "Server is now in the classic mode",
	["casual"] = "Casual players can now cast spells!",
	["nocasual"] = "Casual players can no longer cast spells",
	["purge"] = "Purge will now cause a regeneration in classic mode!",
	["nopurge"] = "Purge will no longer cause a regeneration in classic mode!",
	["noevens"] = "Even levels are now restricted",
	["evens"] = "Even levels are now fully enabled",
	["orbmoves"] = "Endgame Orb will now move randomly on its own!",
	["orbstopped"] = "Endgame Orb will no longer move on its own!",
	["infreg"] = "Staircase will regenerate after infinite round!",
	["noinfreg"] = "Staircase will not regenerate after infinite round!",
	["drones"] = "Small Drones enabled!",
	["nodrones"] = "Small Drones disabled!",
	["dronefix"] = "Drones will restore stairs!",
	["nodronefix"] = "Drones will not restore stairs!",
	["droneunlock"] = "Drones will remove cursed intersections!",
	["nodroneunlock"] = "Drones will not remove cursed intersections!",
	["droneuncurse"] = "Drones will restore cursed stairs!",
	["nodroneuncurse"] = "Drones will not restore cursed stairs",
	["dronemove"] = "Drones will move stairs in the default mode!",
	["nodronemove"] = "Drones will not move stairs in the default mode!",
	["dronespin"] = "Drones will spin stairs in the default mode!",
	["nodronespin"] = "Drones will not spin stairs in the default mode!",
	["noinput"] = "Please input a value!",
	["nonumber"] = "Please input a number!",
	["notrace"] = "You cannot change tower levels during a race!",
	["notultimate"] = "You cannot change tower levels during an ultimate spell!",
	["notregen"] = "You cannot change tower levels during a regeneration!",
	["wait"] = "Tower levels are being changed, please wait...",
	["duration"] = "Race duration changed (it will not affect current race)",
	["init"] = "Initial infinite interval time changed",
	["reduction"] = "Infinite reduction time changed",
	["mininf"] = "Minimum infinite interval time changed",
	["cooldown"] = "Rig and event spell cooldown changed",
	["speed"] = "Small drones speed changed",
	["spin"] = "Small drones casting duration changed",
	["max"] = "Maximum target staircases amount changed",
	["min"] = "Minimum target staircases amount changed",
	["curse"] = "Drone curse stairs chance changed",
	["block"] = "Drone curse intersection chance changed",



}

module.serverbroadcast = {
	["pranked"] = "%s pranked %s!",
	["found"] = "%s has found %s's invisible stairs!",
	["disco"] = "%s is enjoying %s's disco music.",
	["trap"] = "%s has fallen for %s's trap.",
	["obby"] = "%s is attempting %s's obby.",
	["default"] = "Drones are now back in the default mode.",
	["reg"] = "Staircase is regenerating.",
	["done"] = "Staircase regeneration complete.",
	["union"] = "%s has merged with their ghost!",
	["eliminated"] = "%s has been eliminated.",
	["won"] = "%s has won the race!",
	--["falsestart"] = "False Start", --removed
	--["countdown"] = "Race in %d seconds!", --removed
	--["noplayers"] = "No racing players, infinite mode will not start!", --removed
	["nojoin"] = "Race is now closed - no new players can join.",
	--["allfalse"] = "All players have False Started!", --removed
	["safety"] = "Tower levels have changed, this race will not start.",
	["leader"] = "%s has taken the lead!",
	["toolate"] = "Nobody has reached the top in time!",
	--["go"] = "GO!", --removed
	["over"] = "Race over!",

	--NEW
	["newrace"] = "%s initiated a race - join them!",
	["joined"] = "%s has joined the	race!",
	["2min"] = "Nobody has challenged %s!",
	["infstart"] = "Infinite race started!",

	--END NEW

}

module.localfeedback = {

	--["cancel"] = "Cancel other spell first!", --removed
	["nomana"] = "Not enough Mana!",
	["notokens"] = "Not enough Tokens!",
	["unlocked"] = "Spell unlocked!",
	["maxmana"] = "Your mana is already at maximum!",
	["nopurchase"] = "You do not need to purchase mana in the tutorial!",
	["notinbasic"] = "Events cannot be cast in the Basic Tower.",
	--this is for chamelon clicking on the basic tower banned class
	--NEW
	["limitset"] = "You have a mana limiter active - purchase prevented.", --for refill mana
	["hasarchitect"] = "You already have the Architect Pass!",
	--END NEW
	["haschameleon"] = "You already have the Chameleon Pass!",
	["hasspectre"] = "You already have the Spectre Pass!",
	["hasmana"] = "You already have the Bigger Storage Pass!",
	["nomuggle"] = "You thought there were secret ultimate spells for Muggle but there weren't.",
	["nonone"] = "You thought there were secret ultimate spells for None but there weren't.",
	["nounlocks"] = "Unlock all basic spells to access ultimate spells!",
	["onetoken"] = "You have been awarded one %s Spell Token!",
	["moretokens"] = "You have been awarded some %s Spell Tokens!",
	["music"] = "Music changed successfully.",
	["nomusic"] = "Music failed to load.",
	["noteleport"] = "Teleport failed!", 
	["norefresh"] = "You cannot refresh yet.",
	["nounion"] = "You can't use Ghost Union right now.",

	--NEW
	["failedjoin"] = "Failed to join the race.",
	--END NEW

}


--NEW (redone)
module.switchon = {

	["JOKER1"] = "You will no longer reveal invisible stairs.",
	["WICKED1"] = "You will no longer trigger below Wicked Rigs.",
	["KEEPER1"] = "You will no longer trigger below Keeper Rigs.",
	["SPECTRE1"] = "You will no longer trigger below Spectre Rigs.",
	["HACKER1"] = "Escalators immunity on.",
	["HACKER2"] = "Escalators and rig immunity on.",
	["ARCHON1"] = "Only upward gates will teleport you.",
	["DRIFTER1"] = "You will no longer trigger below Drifter Rigs.",
	["SPLICER1"] = "You will no longer trigger below Splicer Rigs.",
	--["REAVER1"] = "You will no longer trigger below Reaver Rigs.", --removed
	--["GREMLIN1"] = "Nearby Corkscrews locked.", --removed
	["NONE"] = "All special effects immunity on.",

}

module.switchoff = {

	["JOKER1"] = "You will now reveal invisible stairs.",
	["WICKED1"] = "You will now trigger below Wicked Rigs.",
	["KEEPER1"] = "You will now trigger below Keeper Rigs.",
	["SPECTRE1"] = "You will now trigger below Spectre Rigs.",
	["HACKER1"] = "Escalator immunity off.",
	["HACKER2"] = "Escalator and rig immunity off.",
	["ARCHON1"] = "All except down gates will teleport you.",
	["DRIFTER1"] = "You will now trigger below Drifter Rigs.",
	["SPLICER1"] = "You will now trigger below Splicer Rigs.",
	--["REAVER1"] = "You will now trigger below Reaver Rigs.", --removed
	--["GREMLIN1"] = "Nearby Corkscrews unlocked.", --removed
	["NONE"] = "All special effects immunity off.",
}
--END NEW

local timedSpell = "%s just cast the %s spell!"

module.timedspells = {}


module.eventspells = {

	["patronrigevent"] = "%s has just rigged all normal stairs with Mana Gift!",
	["patronevent"] = "%s has just overloaded the tower with stairs!",
	["patronaltevent"] = "%s has just shrunk all normal stairs!",

	["jokerrigevent"] = "%s has just rigged all normal stairs with the Flip spell!",
	["jokerevent"] = "%s has just hidden all normal stairs!",
	["jokeraltevent"] = "%s has just flipped all normal stairs!",

	["wickedrigevent"] = "%s has just rigged all normal stairs with Destroy spell!",
	["wickedevent"] = "%s has just destroyed all normal stairs!",
	["wickedaltevent"] = "%s has just destroyed ALL stairs!",

	["keeperrigevent"] = "%s has just rigged all normal stairs with the Random Move spell!",
	["keeperevent"] = "%s has just shuffled all normal stairs!",
	["keeperaltevent"] = "%s has just restored all stairs!",

	["spectrerigevent"] = "%s has just rigged all normal stairs with a 50%% chance of ghosting!",
	["spectreevent"] = "%s has just phantom shuffled all normal stairs!",
	["spectrealtevent"] = "%s has just ghosted all normal stairs!",

	["hackerrigevent"] = "%s has just rigged all normal stairs with the Glitch spell!",
	["hackerevent"] = "%s has turned all normal stairs into Escalators!",
	["hackeraltevent"] = "%s has turned all normal stairs into upwards Escalators!",

	["thiefrigevent"] = "%s has rigged all normal stairs with Mana Steal!",
	["thiefevent"] = "%s has flattened all normal stairs!",
	["thiefaltevent"] = "%s has created bypasses on all levels!",

	["archonrigevent"] = "%s has just rigged all normal stairs with Phase spell!",
	["archonevent"] = "%s has just randomly gated all normal stairs!",
	["archonaltevent"] = "%s has just vertically gated all normal stairs!",

	["drifterrigevent"] = "%s has just rigged all stairs with Spin spell!",
	["drifterevent"] = "%s has just randomly drifted all normal stairs!",
	["drifteraltevent"] = "%s has just lifted all normal stairs!",

	["hereticrigevent"] = "%s has just rigged all normal stairs with Possess spell!",
	["hereticevent"] = "%s has just schismatized all normal stairs!",
	["hereticaltevent"] = "%s has just cursed all normal stairs!",

	["splicerrigevent"] = "%s has just rigged all normal stairs with Splice spell!",
	["splicerevent"] = "%s has just spliced all normal stairs!",
	["spliceraltevent"] = "%s has just split all normal stairs!",

	["necromancerrigevent"] = "%s has just rigged all normal stairs with Soulless spell!",
	["necromancerevent"] = "%s has just overloaded the tower with Soulless stairs!",
	["necromanceraltevent"] = "%s has just turned all normal stairs Soulless!",

	["gremlinrigevent"] = "%s has just rigged all normal stairs with Hypnotise spell!",
	["gremlinevent"] = "%s has just revolved all normal stairs!",
	["gremlinaltevent"] = "%s has just overloaded the tower with Tram stairs!",

	["reaverrigevent"] = "%s has just rigged all normal stairs with Reflect spell!",
	["reaverevent"] = "%s has just turned all normal stairs into random One-Ways!",
	["reaveraltevent"] = "%s has turned all normal stairs into Glass Stairs!",

	["newmode"] = "%s has just switched drones into %s mode!",

	["chameleonrigevent"] = "%s has just rigged all normal stairs with a Mystery spell!"
}

module.spells.extras = {

	["Prompt"] = "Click a spell below, to learn how to use it",
	["Title1"] = "Basic spells",
	["Title2"] = "Unique ultimate spells",
	["Title3"] = "Shared ultimate and basic spells",
	["ManaCost"] = "Mana Cost: %s", 
	["TokenCost"] = "Token Cost: %s", 
	["Special"] = "Special requirements: %s",
	["Execution"] = "Execution: %s",
	["Description"] = "Description: %s",
	["basic"] = "Basic",
	["ultimate"] = "Ultimate",
	["unlock"] = "0 (3 to unlock)",
	["none"] = "No special requirements",

	--NEW
	["LeftHand"] = "Left Hand",
	["RightHand"] = "Right Hand",

}

module.gui.mana = {

	["mana"] = "MANA", --main name
	["ghost"] = "GHOST",
	["spirit"] = "SPIRIT", --only for spirit spectres
	["welcome"] = "WELCOME",
	["drones"] = "DRONES",
	["orb"] = "ORB",
	["refill"] = "REFILL", --for all 2nd rank bonuses
	["overload"] = "OVERLOAD",
	["steal"] = "STEAL",
	["gift"] = "GIFT",
	["share"] = "SHARE",
	["prank"] = "PRANK",
	["possession"] = "POSSESSION",
	["ritual"] = "RITUAL",
	["purge"] = "PURGE",
	["blessing"] = "BLESSING",
	--["hack"] = "HACK", --removed
	["stash"] = "STASH",
	["backdoor"] = "BACKDOOR",
	["chamber"] = "CHAMBER",
	["base"] = "BASE",
	["circus"] = "CIRCUS",
	["shelter"] = "SHELTER",
	["haven"] = "HAVEN",
	["study"] = "STUDY",
	["nether"] = "NETHER",
	["guild"] = "GUILD",
	["nexus"] = "NEXUS",
	["oasis"] = "OASIS",
	["hub"] = "HUB",
	["mirror"] = "MIRROR",
	["grave"] = "GRAVE",
	["shack"] = "SHACK",
	["regen"] = "REGENERATE",
	["optimus"] = "OPTIMUS",
	["tutorial"] = "TUTORIAL",--player mana is drained upon starting tutorial

}


module.gui.gameover.extras = {

	--["noobs"] = "Tutorials are for noobs!", --removed
	["possessed"] = "Those annoying Heretics!",
	["hypnotised"] = "Where am I?",
	--NEW
	["reflected"] = "Let me out!",
	--END NEW
	["new"] = "New rank acquired - %s",
	["record"] = "NEW RECORD!",
}

module.gui.gameover.raceplacements = {
	"YOU HAVE WON THE RACE!",
	"SECOND PLACE!",
	"THIRD PLACE!",
	"You have placed fourth.",
	"You have placed fifth.",
	"You have placed sixth.",
	"You have placed seventh.",
	"You have placed eighth.",
	"You have placed ninth.",
	"You have placed tenth.",
	"You have placed eleventh.",
	"You have placed twelfth.",
}

-- PREPARATION --

--fill in common rank descriptions
for class,_ in pairs(TowerData.RANKED_ALIGNMENTS) do

	for rank, desc in pairs(CommonPerksInsertALignment) do

		if module.gui.ranks[class][rank] then continue end

		module.gui.ranks[class][rank] = string.format(desc,class)

	end

	for rank, desc in pairs(CommonPerksInsertTimedSpell) do

		if module.gui.ranks[class][rank] then continue end

		local spell

		for key, info in pairs(SpellData) do

			if info.class ~= class or not info.timed then continue end

			spell = key
			break

		end
		module.gui.ranks[class][rank] = string.format(desc,module.spells.names[spell])


	end

end

--fill in common spell names
for spell, desc in pairs(CommonSpellNames) do

	for class, _ in pairs(TowerData.RANKED_ALIGNMENTS) do

		if class == "NONE" then continue end

		local Capitalized = string.sub(class,1,1) .. string.lower(string.sub(class,2,-1))

		module.spells.names[string.lower(class) .. spell] =  string.format(desc,Capitalized)


	end

end

--fill in timed spell messages
for spell, data in pairs(SpellData) do
	if not data.timed or not data.class then continue end
	module.timedspells[spell] = string.format(timedSpell,"%s",module.spells.names[spell])
end

return module
