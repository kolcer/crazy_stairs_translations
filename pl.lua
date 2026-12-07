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
	['gotit'] = "You have received %s game pass, courtesy of %s",
	['given'] = "%s has received %s game pass!",

	["notenough"] = "Musisz ukończyć przynajmniej %d wejść, aby móc się przenosić do innych wież.",
	["failedjoin"] = "Failed to join the race.",
	["noobteleport"] = "Complete the tutorial to be able to switch towers!",

	["architect"] = "Architect",
	["mana"] = "+10 Zasobnika Many",
	["spectre"] = "Spectre",
	["chameleon"] = "Chameleon",

	["race"] = "Dołączyć do wyścigu?",
	["racein"] = "Wyścig za:",
	["go"] = "RUSZAJCIE!",
	["raceoff"] = "Wyścig anulowany",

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
	["rigevent"] = "Ustawka %s",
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
	["lower"] = "RANGA JESZCZE NIE ZDOBYTA",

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
		[6] = "Dostaniesz 1 Mana za każdym razem, gdy zniszczysz specjalne schody.",
		[8] = "Masz teraz opcję, aby unikać aktywacji schodów typu Ustawka WICKED.",
		[9] = "Możesz teraz niszczyć przeklęte schody.",
	},
	["SPECTRE"] = { 
		[4] = "Dostaniesz 1 Mana extra, gdy zbierzesz Mana za pomocą Ducha.", 
		[5] = "Zaklęcie Sublimacja jest teraz darmowe.",
		[6] = "Możesz ukończyć wspinaczkę, dotykając Kuli Końcowej za pomocą Ducha.",
		[8] = "Masz teraz opcję, aby unikać aktywacji schodów typu Ustawka SPECTRE.", 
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
		[9] = "Masz teraz opcję, aby uniknąć przeniesień w innych kierunkach niż góra.",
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
		[9] = "Odzyskasz teraz 1 Mana za każdym razem, jak wyprostujesz schody.",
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
		[9] = "Zaklęcie Odzyskaj Manę, przywróci Ci 10 punktów zamiast 6 i 5 punktów zamiast 3 dla graczy blisko Twojego Ducha.",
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
		[6] = "Twoja prędkość poruszania się jest teraz szybsza o 10%.",
		[7] = "Twoja prędkość poruszania się jest teraz szybsza o 20%.",
		[8] = "Twoja prędkość poruszania się jest teraz szybsza o 30%.",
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

	["info"] = "Potrzebujesz 3 żetonów, aby odblokować zaklęcie.",

}

module.gui.feedback = {

	["title"] = "WYŚlIJ OPINIE",
	["prompt"] = "Kliknij tutaj, aby wysłać opinię dla twórców gry! (minimum 20 liter, bardzo prosimy — bez spamu)",
	["send"] = "WYŚLIJ",
	["locked"] = "BLOKADA",

}

module.gui.settings = {

	--NEW

	["Gameplay"] = "USTAWIENIA GRY",
	["Interface"] = "USTAWIENIA INTERFEJSU",

	["Billboard"] = "Pokazuj własny bilbord",
	["Rank"] = "Pokazuj ogólną rangę na bilbordzie",
	["Morph"] = "Pokazuj animację zmiany dla klas DECEIVER i USURPER",
	["ManaLimit"] = "Zmiejsz wielkość zasobnika Many, dla dodatkowej przeszkody",

	["KChoices"] = "Pokazuj okno wyboru kierunku zaklęć dla klasy KEEPER",
	["HChoices"] = "Pokazuj okno wyboru kierunku zaklęć dla klasy HACKER",
	["AChoices"] = "Pokazuj okno wyboru kierunku zaklęć dla klasy ARCHON",
	["SChoices"] = "Pokazuj okno wyboru kierunku zaklęć dla klasy SPLICER",
	["GChoices"] = "Pokazuj okno wyboru kierunku zaklęć dla klasy GREMLIN",
	["CChoices"] = "Pokazuj okno wyboru kierunku zaklęć dla klasy CHAMELEON",


	["List"] = "Pokaż animowaną listę graczy, zamiast tradycyjnej listy Roblox",
	["SwitchBack"] = "Automatyczna zmiana na bazowe zaklęcia, po ukończonym specjalnym zaklęciu",
	["SafeCancel"] = "Pokazuj okno potwierdzające anulowanie czasowego zaklęcia",
	["Multi"] = "Pokazuj okno multi żetonów po zakończonej wspinaczce, jeśli takie posiadasz",
	["UISize"] = "Zmień wielkość interfejsu użytkownika (w procentach - %)"
	--END NEW

}

module.gui.gameover = {}

module.gui.gameover.results = {

	["time"] = "CZAS WSPINACZKI",
	["cTime"] = "REKORD %s", --%s will be replaced by the used class
	["cClimbs"]	= "WEJŚCIA %s", --%s will be replaced by the used class
	["tokens"] = "ŻETONY %s", --%s will be replaced by the used class
	["multitokens"] = "MULTI ŻETONY",
	["rank"] = "AKTUALNA RANGA",
	["role"] = "OGÓLNA RANGA",
}

module.gui.gameover.messages = {

	["PATRON"] = {
		"POMAGAJ, CHROŃ i TWÓRZ",
		"Trzeba pomóc nowym graczom!",
		"Bez nas patronów, nie ma nadziei...",
		"11 z 10 na skali przydatności.",
		"Dzieląc się, dbasz o innych.",
		"Nigdy nie można mieć za dużo schodów.",
		"Nie ma 'JA' w drużynie, ale na pewno jest PATRON.",
		"Nie da się zrobić wieży bez schodów.",
		"Kolejna robota dobrze wykonana!",
	},
	["JOKER"] = {
		"OSZUKUJ, GMATWAJ i ŚMIEJ SIĘ",
		"Ta wieża to jakiś dowcip.",
		"Skąd ta powaga?",
		"HA! HA! HA!",
		"Zrelaksuj się i patrz jak spadają...",
		"Co się dąsasz?",
		"You know the rules and so do I",
		"Beze mnie byłoby nudno.",
		"Oszukane schody są prawdziwe.",
	},
	["WICKED"] = {
		"ZAPOBIEGAJ, BLOKUJ i NISZCZ",
		"Nie jestem zły, tu jest po prostu za dużo schodów.",
		"Te schody muszą być usunięte.",
		"Patrz, jak świat płonie.",
		"Ta wieża wygląda lepiej bez schodów.",
		"Zniszczę Twój umysł, duszę i ciało. (no i schody)",
		"1)Zrób obby 2)Patrz, jak nooby się męczą 3)Delektuj się",
		"Wszystko kiedyś zostanie unicestwione.",
		"Oczyść Swój umysł - ale najpierw oczyść schody.",
	},
	["SPECTRE"] = {
		"ZNIKINIJ, UKRYJ SIĘ i TELEPORTUJ",
		"Oczywiście, że teleportacja jest bezpieczna.",
		"Nie zniewolisz mnie.",
		"Piękno sublimowanych schodów jest niedoceniane.",
		"Ludzie spadają? To nie mój problem.",
		"W zasadzie wszystkie problemy można rozwiązać teleportacją.",
		"Jak raz zaczniesz się teleportować, to już nie przestaniesz.",
		"Przynajmniej nie teleportuję schodów.",
		"Nie ociągać się nooby!",
	},
	["MUGGLE"] = {
		"WSPINAJ SIĘ, SKACZ i SPADAJ",
		"Nie mieliśmy tych przereklamowanych zaklęć w wersji alfa.",
		"Przysięgam, że drony robią sobie z nas żarty.",
		"Zawsze jest jakaś droga.",
		"Skoki dookoła schodów to sztuka.",
		"Mój sekret? Używam głowy!",
		"Nie wierzę w magię.",
		"Czasami trzeba poczekać na drona, jak w prawdziwym życiu...",
		"Ludzie używają zaklęć? Nooby!",
	},
	["CHAMELEON"] = {
		"KOPIUJ, IMITUJ i ZASKAKUJ",
		"Nie chce mi się wymyślać zaklęć.",
		"Więcej różnorodności - więcej zabawy",
		"Praca zespołowa to przeżytek - zrób wszystko sam!",
		"Umiejętność dopasowania się to podstawa ewolucji.",
		"Oczywiście, że jestem decyzyjny, po prostu lubię zmieniać zdanie.",
		"Opanowałeś klasę? Ja opanowałem wszystkie klasy!",
		"Tylko jedna klasa? Nudy!",
		"Lubię chaos.",
	},
	["KEEPER"] = {
		"PRZESUŃ, NAPRAW i KONTROLUJ",
		"Przestańcie psuć moją wieżę!",
		"Kolejny sukces dla frakcji KEEPER!",
		"Misja udana!",
		"Lubię porządek.",
		"Chaos opanowany.",
		"Jestem jedyną słuszną klasą.",
		"Któregoś dnia ogarnę tę wieżę!",
		"Naprawione schody = szczęśliwe schody",
	},
	["THIEF"] = {
		"POŻYCZ, UŻYJ i ZWRÓĆ",
		"Tak naprawdę to ja tylko pożyczam.",
		"Płaska kraina jest przepiękna.",
		"Przynajmniej nie kradnę platform.",
		"Po prostu nie wchodźcie na Ustawkę THIEF, jaki problem?",
		"A czy widzieliście, że coś kradnę?",
		"Jestem jak Janosik - kradnę bogatym i daję sobie.",
		"Chyba nikt nie zauważy, że jednych schodów brakuje...",
		"Redystrybucja schodów sposobem na anarchię.",
	},
	["HACKER"] = {
		"DESZYFRUJ, USZKADZAJ I ŁAM",
		"Uczciwa rozgrywka? Coś takiego nie istnieje.",
		"Chwila! Ta wieża nie jest prawdziwa! Czy my żyjemy w symulowanej grze Roblox?",
		"01010111 01001001 01010111 01000001 01010100 00100000 01010000 01001111 01001100 01010011 01001011 01000001",
		"A widzieliście tutaj jakieś reguły?",
		"Ja oszukuję? Wszyscy oszukują!",
		"W sumie to tylko małe zmiany i ulepszenia - ciężko to nazywać hakiem...",
		"Liczy się tylko prędkość!",
		"Ruchome schody na całe życie!",
	},
	["HERETIC"] = {
		"NIE POZWOLĘ CI PRZEJŚĆ",
		"Zabronić czarnej magii to jak zabronić zabawy.",
		"Opętuj ludzi. Overmind musi się pożywiać!",
		"Śmierć i rozkład",
		"Mroczny rytuał ukończony...",
		"Nie powinniśmy się ograniczać.",
		"Bądź opętany!",
		"Przejdź na ciemną stronę - jest łatwiejsza!",
		"To nie mój problem, że droga się blokuje.",
	},
	["ARCHON"] = {
		"OTWÓRZ PORTAL, ???, ZYSK",
		"Kiedyś rządziliśmy tą wieżą!",
		"Planuj naprzód, aby zwyciężyć.",
		"Ucz się pilnie, aby odnieść sukces.",
		"Umiejętność łączenia schodów jest sztuką.",
		"Daj się ponieść schodom.",
		"Tort to kłamstwo!",
		"Na każdy problem jest połączenie.",
		"Udało się wszystko pogmatwać.",
	},
	["DRIFTER"] = {
		"SERFUJ, OKIEŁZNUJ i SZYBUJ",
		"Po co komu schody? Jesteśmy w kosmosie!",
		"Lećcie, głupcy!",
		"Serfuj na słonecznym wietrze.",
		"Nie ma czegoś takiego jak dół w kosmosie.",
		"Zdryfuj wszystko i zacznij skakać!",
		"Nie zatrzymuj się - dryfuj",
		"Kocham ruchome platformy!",
		"Nie przestawaj serfować.",
	},
	["SPLICER"] = {
		"SKRĘĆ, SPLĄTAJ i POŁĄCZ",
		"Nigdy nie podążaj prostą drogą zbyt długo.",
		"Życie jest zapętlone!",
		"Bałagan dla jednych to porządek dla SPLICER.",
		"Jasne że te schody można połączyć!",
		"Łącz się z ludźmi? - eee, ŁĄCZ SIĘ ZE SCHODAMI!",
		"Mój umysł też jest nieźle zapętlony...",
		"Podzielić czy połączyć? - Oto jest pytanie!",
		"Dzięki za ratunek, Markerquest!",
		"Ta wieża jest zbyt prosta!",
	},
	["REAVER"] = {
		"ODBIJ, WYMIEŃ i ZŁĄCZ",
		"Zwierciadła to bramy do innych wymiarów.",
		"Ta wieża to iluzja.",
		"W zwierciadle widać Twoją duszę",
		"Czy my obserwujemy ich, czy oni obserwują nas?",
		"Siedem lat nieszczęścia. Dla mnie czy dla mojego odbicia?",
		"Czy to Duchy są uwięzione za zwierciadłem, czy to my?",
		"Ja już nie widzę siebie, ja widzę przyszłość!",
		"MAMO! TO NIE JEST FAZA!!!",
		"Przestań się do mnie skradać!",
	},
	["NECROMANCER"] = {
		"PODĄŻAJ, ODNAWIAJ i KORZYSTAJ",
		"My Cię nie nawiedzamy, my chcemy być przyjaciółmi!",
		"Twoja Dusza jest MOJA!",
		"Podążaj za moim Duchem. Zaufaj mi!",
		"W pobliżu mojego ducha jest bezpiecznie. Czemu miałbym kłamać?",
		"Czas na żniwa dusz.",
		"Mamy po prostu zły PR. Winimy Hollywood.",
		"Jeśli śmierć jest zła, to nekromancja musi być dobra.",
		"Muszę zbierać dusz- To zaczy Mana! muszę zbierać Mana.",
		"Ja się nie boję upadku! To jest zaklęcie strategiczne!",
	},
	["GREMLIN"] = {
		"OBRÓĆ, ZAKRĘĆ i ZAHIPNOTYZUJ",
		"Pobaw się ze mną!",
		"You spin me right 'round, baby, right 'round",
		"Ta wieża jest za nudna!",
		"Jasne, że naprawię ci te schody, heheh",
		"Czy Ci się podoba moje arcydzieło? Nie? To peszek, ja dopiero zaczynam!",
		"Lekarz kazał mi się zrelaksować, a ja się właśnie tak relaksuję.",
		"Patrz i ucz się JOKER! Żartowałem, przyjmij mnie z powrotem do cyrku, błagam!",
		"Gdzie się podziały te schody?",
		"Ale jadzaaaaaa!!!!!!!",
	},
	["NONE"] = {
		"NIE RÓB, PRZESTAŃ i WSTRZYMAJ SIĘ",
		"MUGGLE nas zdradził, nic oznacza NIC.",
		"[wstaw tutaj tekst końcowy]",
		"Jeśli nic nie robisz, to nigdy nie zrobisz nic źle.",
		"Na szczycie wieży nie ma niczego.",
		"Zdajecie sobie sprawę że klasa NONE, to była tylko łatka na buga, tak?",
		"Podskocz na polu aby zmienić klasę. Lub nie skacz - ja jestem tylko tekstem w grze.",
		"To jest prawidłowy sposób wchodzenia na wieżę.",
		"Ja nie czuję już moich nóg.",
		"Prędkość chodzenia i wysokość skoku są przereklamowane.",
		"Technicznie rzecz biorąc, ja jestem pierwszą klasą utworzoną w grze.",
	},

}

module.gui.gameover.maxrank ={

	["SAVIOUR"] = "Nie zostawimy żadnego nooba!",
	["IT"] = "Ciągłe robienie psikusów - to jest życie!",
	["ANNIHILATOR"] = "Zniszcz wszystko!",
	["AETHER"] = "Wkrocz w świat Ætheru.",
	["DABSFORLIF"] = "Zaklęcia są przereklamowane!",
	["USURPER"] = "Ja po prostu lubię wszystkie zaklęcia.",
	["ADMIRAL"] = "Porządek przywrócony.",
	["OUTLAW"] = "Moje, moje, wszystkie MOJE!",
	["ZERO"] = "Zainstalowano rootkit-a.",
	["EXILED"] = "Ekskomunika",
	["ILLUMINATI"] = "Potwierdzono zakon Iluminatów",
	["STRIDER"] = "Ja pojadę windą...",
	["DEATHBRINGER"] = "Powstań, powstań, POWSTAŃ!!!",
	["OPTIMUS"] = "Splątanie",
	["ILLUSION"] = "Jesteśmy JEDNOŚCIĄ",
	["DAEMON"] = "Kręcisz mną w kółko i kółko.",
	["BLACK HOLE"] = "Nicość", 

}

module.gui.gameover.credits = {

	["crazy"] = "SZALONE",
	["stairs"] = "SCHODY",
	["game"] = "Gra stworzona przez:",
	["models"] = "Modele:",
	["icons"] = "Icony zaklęć:",
	["boxes"] = "Skyboksy:",
	["data"] = "Moduł zapisu danych:",
	["translators"] = "TŁUMACZE:",
	["testers"] = "TESTERZY:",
	["thanks"] = "SPECJALNE PODZIĘKOWANIA:",
	["music"] = "MUZYKA:",


	["climb"] = "muzyka wejścia",
	["endgame"] = "muzyka końcowa",
	["ghost"] = "Muzyka Unii z Duchem",
	["disco"] = "Muzyka schodów dyskotekowych",
	["elevator"] = "Muzyka Wind", --drifter platforms
	["crazies"] = "Muzyka Szalonych Schodów", --gremlin crazy stairs music
	["finish"] = "Dziękujemy za grę!",

}

module.static = {

	["bas_1"] = "PODSTAWOWA WIEŻA",
	["bas_2"] = "Jak grać?",
	["bas_3"] = "Celem gry jest wejście na samą górę wieży i złapanie kuli końcowej. Zanim jednak to nastąpi, należy wybrać klasę, podskakując na jednym z pól zmiany w środku mapy.",
	["bas_4"] = "Kiedy już będziesz zadowolony(a) z wyboru, zacznij używać zaklęć i zbieraj kryształy, aby uzupełnić manę potrzebną do ich rzucania.",
	["bas_5"] = "Jak rzucać zaklęcia?",
	["bas_6"] = "Każde zaklęcie wymaga odpowiedniej ilości Mana, aby je rzucić. Jeśli masz wystarczająco, kliknij na nie. Wokół Twoich rąk pojawią się świetliki, potwierdzające, że udało Ci się rzucić zaklęcie.",
	["bas_7"] = "Po rzuceniu zaklęcia trzeba je jeszcze wykonać. Wszystkie zaklęcia są wykonywane poprzez skok. W zależności od rodzaju zaklęcia, trzeba podskoczyć na platformie bądź na schodach. Po rzuceniu zaklęcia pojawią się strzałki, które podpowiedzą Ci gdzie podskoczyć.",
	["bas_8"] = "Po ukończeniu wspinaczki dostaniesz 3 żetony. Dzięki nim będziesz mógł/mogła odblokować kolejne 1 zaklęcie. Nie można używać tokenów danej klasy do odblokowania zaklęcia innej klasy.",
	["bas_9"] = "Jak rzucać ostateczne zaklęcia?",
	["bas_10"] = "Aby rzucać ostateczne zaklęcia, trzeba najpierw odblokować wszystkie podstawowe zaklęcia. Nie ma potrzeby odblokowywania ostatecznych zaklęć, ale wymagają one żetonów do rzucania, a nie Many.",
	["bas_11"] = "Ukończ wspinaczkę odpowiednią liczbę razy, aby odblokować wszystkie podstawowe zaklęcia. Wygrywając wyścig, dostaniesz więcej żetonów. Jest również opcja zakupu żetonów. Jak już odblokujesz zaklęcia ostateczne, kliknij pierwszą ikonę z lewej albo wciśnij klawisz 'C'",
	["bas_12"] = "Niektóre zaklęcia ostateczne są czasowe i nie wymagają wykonania. Poczytaj o zaklęciu w bazie danej klasy, aby dowiedzieć się więcej. Anulowanie czasowego zaklęcia nie zwróci Ci żetonów.",

	["cla_1"] = "ZWYKŁA WIEŻA",
	["cla_2"] = "Więcej klas!",
	["cla_3"] = "W Normalnej Wieży, w dodatku do klas z Wieży Podstawowej, możesz również zagrać jako Gremlin, Splicer, Archon, Reaver, Heretic albo nawet jako Muggle bez zaklęć.",
	["cla_4"] = "Te klasy są znacznie trudniejsze do opanowania w porównaniu do klas z wieży podstawowej, a ponadto możesz się spodziewać więcej szalonych schodów w tej wieży.",
	["cla_5"] = "Strzeż się Architektów!",
	["cla_6"] = "W przeciwieństwie do Podstawowej Wieży, Zwykła Wieża może zawierać Architektów z przepustką oraz Architektów w wirtualnej rzeczywistości.",
	["cla_7"] = "Architekt to specjalna klasa z możliwością lotu. Architekci mają nieskończoną ilość many i mogą być pomocni bądź utrapieniem dla innych graczy. Spotkasz ich w każdej, z wyjątkiem Podstawowej Wieży.",
	["cla_8"] = "Spotkanie z Architektem może być błogosławieństwem lub przekleństwem, a udana próba ucieczki przed złośliwym graczem będzie wymagała dużych umiejętności i mistrzowskiego opanowania wybranej klasy.",
	["cla_9"] = "Zdarzenia i Ustawki!",
	["cla_10"] = "W Normalnej Wieży gracze mogą rzucać zaklęcia zdarzeń i ustawek.",
	["cla_11"] = "W przeciwieństwie do Podstawowej Wieży wszystkie Twoje Ostateczne zaklęcia są odblokowane.",
	["cla_12"] = "Możesz rzucać zaklęcia zdarzeń, które wpłyną na całą wieżę, bądź Ustawki, które zaczarują wszystkie schody efektem z wybranej klasy.",

	["pro_1"] = "WIEŻA PROFESJONALNA",
	["pro_2"] = "Restrykcje poziomów parzystych",
	["pro_3"] = "W wieży profesjonalnej niektóre zaklęcia nie mogą być rzucane na poziomach parzystych. Pułapka, Przywołaj Portal, Pionowy Teleport, Spiralne Schody i Losowy Teleport mogą być tylko wykonane na poziomach nieparzystych.",
	["pro_4"] = "Klasa DRIFTER nie może również dryfować platform na poziomach parzystych. Wszystkie te platformy są oznaczone pustym, czerwonym okręgiem w ich środku.",
	["pro_5"] = "Przeklęte Schody",
	["pro_6"] = "W wieży profesjonalnej drony będą tworzyć przeklęte schody i zamieniać normalne schody w przeklęte. Jest 20% szansy na pojawienie się przeklętych schodów. Strzałki kierunkowe nie pojawią się w pobliżu przeklętych schodów.",
	["pro_7"] = "Przeklęte schody są niewrażliwe na większość zaklęć. Nie można się przez nie teleportować ani używać zaklęcia „Przeniknij”. Ponadto wszystkie zaklęcia, które spowodowałyby unicestwienie przeklętych schodów, nie udadzą się. (jak 'Przesunięcie' klasy KEEPER).",
	["pro_8"] = "Tylko klasy HERETIC i KEEPER z rangą ADMIRAL mogą odczarować przeklęte schody. 'Czystka' i 'Naprawa' również je usuną, ale drony zawsze będą tworzyć nowe w profesjonalnej wieży.",
	["pro_9"] = "Klątwy",
	["pro_10"] = "W wieży profesjonalnej drony będą rzucać klątwy. Kiedy dron odnajdzie pusty przedział, jest 20% szansy na rzucenie klątwy przez niego. Strzałki kierunkowe zamienią się w krzyżyki, oznaczając ten przedział jako klątwę.",
	["pro_11"] = "Przedziały z klątwą powstrzymują wszystkie zaklęcia kierunkowe wykonywane na platformach. Nie można tworzyć schodów, połączeń ani teleportować się przez klątwę.",
	["pro_12"] = "Tylko klasy HERETIC, KEEPER z rangą ADMIRAL i drony mogą ściągać klątwy. Tak jak z preklętymi schodami, 'Czystka' WICKED również je usunie, ale podczas regeneracji w profesjonalne wieży, zawsze nowe się pojawią.",

	["inf_1"] = "NIEKOŃCZĄCA SIĘ WIEŻA",
	["inf_2"] = "WYŚCIG OBOWIĄZKOWY",
	["inf_3"] = "W niekończącej się wieży wyścig jest obowiązkowy. Zwykli gracze nie mogą rzucać zaklęć i nie dostaną żadnych nagród za wspinaczkę. Kula końcowa po dotknięciu daje tylko 10 Mana.",
	["inf_4"] = "Aby 'ukończyć' nieskończoną wieżę, dołącz do wyścigu i spróbuj nie spaść z wieży tak długo, jak potrafisz. Nagrody otrzymasz (jeśli w ogóle) po eliminacji.",
	["inf_5"] = "Updały Dron",
	["inf_6"] = "W Niekończącej się wieży Upadły Dron (środkowy) posiada dodatkowe zadanie.",
	["inf_7"] = "W każdej rundzie wyścigu Upadły Dron stworzy 2 nowe poziomy. Każdy parzysty poziom będzie ograniczony. Jest również szansa na przeklęte schody i klątwy.",
	["inf_8"] = "Pierwsza runda trwa 20 sekund. Każda kolejna runda będzie krótsza o pół sekundy, aż do momentu, kiedy poziomy będą tworzone szybciej niż da się na nie wspinać.",
	["inf_9"] = "Kasownik",
	["inf_10"] = "Kasownik to specjalne pole siłowe, które będzie się podnosić razem z wieżą i usuwać dolne poziomy. Jeśli Kasownik Cię dogoni, zostaniesz wyeliminowany/a. Jest podobny do unoszącej się Lawy w innych grach.",
	["inf_11"] = "Podobnie do Upadłego Drona, Kasownik będzie przyspieszał. Jednakże jego prędkość będzie jednolita i będzie usuwał poziomy równomiernie.",
	["inf_12"] = "Schody i platformy dotknięte przez Kasownik zostaną unicestwione. Staraj się unikać kasownika tak długo, jak to będzie możliwe, aby wygrać wyścig.",

	["cus_1"] = "WIEŻA MODYFIKOWALNA",
	["cus_2"] = "TY DECYDUJESZ!",
	["cus_3"] = "W wieży modyfikowalnej możesz dostosować wszystkie ustawienia wieży do swoich potrzeb.",
	["cus_4"] = "Nagrody w wieży modyfikowalnej są zmniejszone o połowę. Dostaniesz żeton po pokonaniu 12 poziomów i kwalifikujące wejście po 30 poziomach.",
	["cus_5"] = "Ustawienia Wieży",
	["cus_6"] = "Zmieniając ustawienia Wieży, wszystko zależy od Ciebie. Zmień ilość poziomów, ogranicz poziomy parzyste albo nawet ustaw wieże w niekończący się tryb.",
	["cus_7"] = "Tylko właściciel serwera może zmieniać ustawienia. Właściciel jest wybierany losowo.",
	["cus_8"] = "",
	["cus_9"] = "Ustawienia Dronów",
	["cus_10"] = "Możesz również zmienić ustawienia dronów. Zmień maksymalną ilość schodów, minimalną, albo całkowicie wyłącz drony.",
	["cus_11"] = "",
	["cus_12"] = "",

	["vr_1"] = "WIRTUALNA RZECZYWISTOŚĆ",
	["vr_2"] = "Architekt w trybie VR",
	["vr_3"] = "Odmiennie od reszty graczy, Architect nie musi wspinać się na wieżę. Twoim zadaniem jest pomagać lub przeszkadzać innym w dojściu na szczyt.",
	["vr_4"] = "Wybór należy do Ciebie. Będziesz zmorą czy zbawcą? A może po prostu chcesz narobić bałaganu? Baw się dobrze!",
	["vr_5"] = "Jak się poruszać?",
	["vr_6"] = "Używaj lewego drążka, aby poruszać się do przodu lub do tyłu. Przechylenie drążka na boki spowoduje porszanie się w lewo lub prawo.",
	["vr_7"] = "Używaj prawego drążka, aby poruszać się w górę lub w dół. Przechylanie drążka spowoduje krokowe obracanie kamery.",
	["vr_8"] = "Staraj się pozostawać poza polem rozgrywki dla lepszej nawigacji i łatwiejszego celowania.",
	["vr_9"] = "Jak rzucać zaklęcia?",
	["vr_10"] = "Aby rzucić zaklęcie, ściśnij magiczną kulę przyciskiem 'złap'. Pojawi się wskaźnik laserowy pomagający w egzekucji zaklęć na schodach i platformach.",
	["vr_11"] = "Wykonaj zaklęcie poprzez naciśnięcie przycisku 'spust', ciągle trzymając przycisk 'złap'. Każda klasa ma 2 zaklęcia, jedno dla schodów i jedno dla platform. Celując w konkretny obiekt, odpowiednie zaklęcie zostanie wybrane automatycznie.",
	["vr_12"] = "Aby zmienić klasę w trybie wirtualnej rzeczywistości, wciśnij i przytrzymaj 'spust' bez wcześniejszego wciskania przycisku 'złap'. Będziesz mógł wtedy zmienić klasę, używając danej ręki drążka.",

	["home_1"] = "DOM MUGGLE",
	["home_2"] = "NASZE HASŁO:\nWSPINAJ SIĘ\nSKACZ\nI\nSPADAJ",
	["home_3"] = "ZALETY:\nBonusy prędkości i skoku na wyższych rangach\nPrawo do nadymania\nWADY:\nBrak zaklęć\nŁatwo utknąć",
	["home_4"] = "'Nie mieliśmy tych przereklamowanych zaklęć w wersji alfa'\ncytat założyciela",

	["oasis_1"] = "OAZA CHAMELEON",
	["oasis_2"] = "NASZE HASŁO:\nKOPIUJ\nIMITUJ\nI\nZASKAKUJ",
	["oasis_3"] = "ZALETY:\nZmienia klasy kiedy chce\nWADY:\nKosztuje Robux\nWymaga dużo czasu aby ulepszyć wszystkie klasy",
	["oasis_4"] = "'Nie chce mi się wymyślać zaklęć'\ncytat założyciela",

	["nexus_1"] = "BANICJA HERETIC",
	["nexus_2"] = "NASZE HASŁO:\nNIE\nPOZWOLĘ\nCI\nPRZEJŚĆ",
	["nexus_3"] = "ZALETY:\nNajlepszy w wieży profesjonalnej\nNie można go zatrzymać\nWADY:\nNiezbyt drużynowy\nZużywa dużo Mana",
	["nexus_4"] = "'Zabronić czarnej magii to jak zabronić zabawy'\ncytat założyciela",

	["guild_1"] = "GILDIA THIEF",
	["guild_2"] = "NASZE HASŁO:\nPOŻYCZ\nUŻYJ\nI\nZWRÓĆ",
	["guild_3"] = "ZALETY:\nOszczędny w Mana\nWszechstronny\nWADY:\nMusi kraść schody\nNie może usunąć przeciwnych schodów",
	["guild_4"] = "'Tak naprawdę to ja tylko pożyczam'\ncytat założyciela",

	["nether_1"] = "MGŁA SPECTRE",
	["nether_2"] = "NASZE HASŁO:\nZNIKNIJ\nUKRYJ SIĘ\nI\nTELEPORTUJ",
	["nether_3"] = "ZALETY:\nSzybkie zaklęcia\nPerfeckcyjny solowo\nWADY:\nKosztuje Robux\nNie polecany do drużyn",
	["nether_4"] = "'Oczywiście, że teleportacja jest bezpieczna'\ncytat założyciela (zaginiony w akcji)",

	["study_1"] = "PRACOWNIA ARCHON",
	["study_2"] = "NASZE HASŁO:\nOTWÓRZ\nPORTAL\n???\nZYSK",
	["study_3"] = "ZALETY:\nUżyteczny Rig\nMyli przeciwników\nWADY:\nTrudny do nauki\nWymaga planowania",
	["study_4"] = "'Kiedyś rządziliśmy tą wieżą'\ncytat założyciela",

	["haven_1"] = "PRZYSTAŃ PATRON",
	["haven_2"] = "NASZE HASŁO:\nPOMAGAJ\nCHROŃ\nI\nTWÓRZ",
	["haven_3"] = "ZALETY:\nŁatwy do nauki\nDrużynowy\nWADY:\nUżywa dużo Mana\nMoże przyciągać pijawki",
	["haven_4"] = "'Trzeba pomóc nowym graczom'\ncytat założyciela",

	["shelter_1"] = "SCHRON DRIFTER",
	["shelter_2"] = "NASZE HASŁO:\nSERFUJ\nOKIEŁZNUJ\nI\nSZYBUJ",
	["shelter_3"] = "ZALETY:\nWszechstronny\nDrużynowy\nWADY:\nWymaga umiejętności akrobacyjnych\nTrudny w wieży profesjonalnej",
	["shelter_4"] = "'Po co komu schody? Jesteśmy w kosmosie!'\ncytat założyciela",

	["circus_1"] = "CYRK JOKER",
	["circus_2"] = "NASZE HASŁO:\nOSZUKUJ\nGMATWAJ\nI\nSMIEJ SIĘ",
	["circus_3"] = "ZALETY:\nStworzony to trolowania\nWyrócenia są bardzo użyteczne\nWADY:\nDrogie zaklęcia\nRujnuje przyjaźnie",
	["circus_4"] = "'Ta wieża to jakiś dowcip'\ncytat założyciela",

	["base_1"] = "KOSZARY KEEPER",
	["base_2"] = "NASZE HASŁO:\nPRZESUŃ\nNAPRAW\nI\nKONTROLUJ",
	["base_3"] = "ZALETY:\nMoże naprawiać schody\nMoże ponownie ich użyć\nWADY:\nWymaga akrobacji do pełnego wykorzystania\nBezużyteczny bez schodów",
	["base_4"] = "'Przestańcie psuć moją wieżę!'\ncytat założyciela",

	["chamber_1"] = "KOMNATA WICKED",
	["chamber_2"] = "NASZE HASŁO:\nZAPOBIEGAJ\nBLOKUJ\nI\nNISZCZ",
	["chamber_3"] = "ZALETY:\nMoże niszczyć schody\nMoże zniszczyć całą wieżę\nWADY:\nZbytino polega na schodach",
	["chamber_4"] = "'Nie jestem zły, tu jest po prostu za dużo schodów'\ncytat założyciela",

	["backdoor_1"] = "FURTKA HACKER",
	["backdoor_2"] = "NASZE HASŁO:\nDESZYFRUJ\nUSZKADZAJ\nI\nŁAM",
	["backdoor_3"] = "ZALETY:\nNajszybsza klasa\nTrudny do śledzenia\nWADY:\nZbytnio polega na schodach\nBezużyteczny w drużynie",
	["backdoor_4"] = "'Uczciwa rozgrywka? Coś takiego nie istnieje'\ncytat założyciela",

	["hub_1"] = "CENTRUM SPLICER",
	["hub_2"] = "NASZE HASŁO:\nSKRĘĆ\nSPLĄTAJ\nI\nPOŁĄCZ",
	["hub_3"] = "PROS:\nWszechstronny\nDobry w drużynach\nWADY:\nTrochę skomplikowany.\nWymaga czasu do opanowania",
	["hub_4"] = "'Nigdy nie podążaj prostą drogą zbyt długo'\ncytat założyciela",

	["shack_1"] = "CHAŁUPA GREMLIN",
	["shack_2"] = "NASZE HASŁO:\nOBRÓĆ\nZAKRĘĆ\nI\nZAHIPNOTYZUJ",
	["shack_3"] = "ZALETY:\nBrak zalet\nPoważnie, nie używać!\nWADY:\nKażdy Cię znienawidzi.\nKAŻDY!",
	["shack_4"] = "'Pobaw się ze mną!'\ncytat założyciela",

	["mirror_1"] = "LUSTRO REAVER",
	["mirror_2"] = "NASZE HASŁO:\nODBIJ\nWYMIEŃ\nI\nZŁĄCZ",
	["mirror_3"] = "ZALETY:\nLustra mogą być używane przez innych graczy\nWADY:\nMechanika połączeń może być myląca na początku.",
	["mirror_4"] = "'Zwierciadła to bramy do innych wymiarów'\ncytat założyciela",

	["grave_1"] = "GRÓB NECROMANCER",
	["grave_2"] = "NASZE HASŁO:\nPODĄŻAJ\nODNAWIAJ\nI\nKORZYSTAJ",
	["grave_3"] = "ZALETY:\nDziała świetnie, jeśli inni gracze podążają za Twoim Duchem.\nWADY:\nZużywa najwięcej Many\nTrudno się przyzwyczaić do obserwacji Ducha.",
	["grave_4"] = "'My Cię nie nawiedzamy, my chcemy być przyjaciółmi!'\ncytat założyciela",

	["studio_1"] = "STUDIO ARCHITECT",
	["studio_2"] = "NASZE HASŁO:\nPROJEKTUJ\nWDRĄŻAJ\nI\nTESTUJ",
	["studio_3"] = "ZALETY:\nMoże latać\nNie używa Mana\nWADY:\nKosztuje Robux\nNie zdobywa wejść i etonów",
	["studio_4"] = "'Teraz ja rządzę tą wieżą!'\ncytat założyciela",

	["not_available"] = "KLASA NIEDOSTĘPNA W PODSTAWOWEJ WIEŻY",

	--SHARED
	["leader_pro"] = "Wieża Zaawansowana liczy się podwójnie", 
	["leader_update"] = "Aktualizacja za: ", 
	["leader_updating"] = "Aktualizuję...", 
	["leader_rank"] = "RANGA",
	["leader_req"] = "WYMAGANE WEJŚCIA",
	["leader_off"] = "MODYFIKOWALNA WIEŻA NIE POSIADA RANKINGÓW.",

	--OVERALL
	["over_title"] = "GENERALNE RANGI",
	["over_desc"] = "Każda zdobyta ranga dodaje 1 punkt",
	["over_rank"] = "RANGA",
	["over_req"] = "WYMAGANA ILOŚĆ PUNKTÓW",
	["emperor_req"] = "* potrzeba Chameleon albo Spectre",
	["overmind_req"] = "** potrzeba Chamelon i Spectre",
	["over_prefix"] = "PREDIMEK",
	["over_passes"] = "ILOŚĆ GAMEPASS\nWYMAGANA",
	["over_notgroup"] = "KOLOR OLIWKOWY - nie jest w grupie",
	["over_group"] = "KOLOR BŁĘKITNY - jest w grupie",
	["over_mod"] = "MODERATOR - gracz jest moderatorem",
	["over_admin"] = "ADMIN - gracz jest administratorem",
	["over_owner"] = "PRANK ME - Twórca gry (sleazel)",

	--OTHER
	["muggle_lead"] = "POCHOPNI MUGGLE",
	["muggle_ranks"] = "RANGI MUGGLE",

	["hacker_lead"] = "ZASZYFROWANI HACKER",
	["hacker_ranks"] = "RANGI HACKER",

	["wicked_lead"] = "BRUTALNI WICKED",
	["wicked_ranks"] = "RANGI WICKED",

	["keeper_lead"] = "PRZYGOTOWANI KEEPER",
	["keeper_ranks"] = "RANGI KEEPER",

	["joker_lead"] = "SZALENI JOKER",
	["joker_ranks"] = "RANGI JOKER",

	["drifter_lead"] = "NAGLI DRIFTER",
	["drifter_ranks"] = "RANGI DRIFTER",

	["patron_lead"] = "SZLACHETNI PATRON",
	["patron_ranks"] = "RANGI PATRON",

	["archon_lead"] = "ZRĘCZNI ARCHON",
	["archon_ranks"] = "RANGI ARCHON",

	["spectre_lead"] = "LATAJĄCY SPECTRE",
	["spectre_ranks"] = "RANGI SPECTRE",

	["thief_lead"] = "POTAJEMNI THIEF",
	["thief_ranks"] = "RANGI THIEF",

	["heretic_lead"] = "BEZLITOŚNI HERETIC",
	["heretic_ranks"] = "RANGI HERETIC",

	["necromancer_lead"] = "NIEŻYWI NECROMANCER",
	["necromancer_ranks"] = "RANGI NECROMANCER",

	["splicer_lead"] = "ZAKRĘCENI SPLICER",
	["splicer_ranks"] = "RANGI SPLICER",

	["reaver_lead"] = "ODBICI REAVER",
	["reaver_ranks"] = "RANGI REAVER",

	["gremlin_lead"] = "PODSTĘPNI GREMLIN",
	["gremlin_ranks"] = "GREMLIN RANKS",

	["chameleon_lead"] = "SZYBCY CHAMELEONS",
	["chameleon_ranks"] = "RANGI CHAMELEON",

	["dailies"] = "DZISIEJSI REKORDZIŚCI",
	["most_climbs"] = "NAJWIĘCEJ WEJŚĆ",
	["most_wins"] = "NAJWIĘCEJ ZWYCIĘSTW", 

}

--TUTORIAL (new)
module.tutorial = {


	["tut_big_1"] = "Witamy w Szalonych Schodach!",
	["tut_big_2"] = "Najpierw naucz się zmieniać klasę. Podskocz na tym polu, aby zamienić się w PATRON",
	["tut_big_3"] = "PATRON może tworzyć schody, ale potrzebuje Mana aby móc to uczynić. Tu jest trochę Mana dla Ciebie!",
	["tut_big_4"] = "Możesz tworzyć schody tym zaklęciem. Kliknij na odpowiedniej ikonie na spodzie Twojego ekranu.",
	["tut_big_5"] = "Wszystkie zaklęcia należy wykonać za pomocą podskoku.",
	["tut_big_6"] = "Czad, co nie? Teraz zmień się w JOKER. Joker może wywracać schody.",
	["tut_big_7"] = "Zbierz tę Manę:",
	["tut_big_8"] = "Użyj tego zaklęcia, aby wywrócić schody.",
	["tut_big_9"] = "Niektóre zaklęcia trzeba wykonać na schodach.",
	["tut_big_10"] = "Teraz zmień się w KEEPER. KEEPER może przesuwać schody.",
	["tut_big_11"] = "Zbierz tę Manę:",
	["tut_big_12"] = "Możesz przesunąć schody za pomocą tego zaklęcia.",
	["tut_big_13"] = "Podskocz na właściwej strzałce, aby przesunąć schody do przodu.",
	["tut_big_14"] = "Teraz zmień się w WICKED. WICKED może usuwać schody.",
	["tut_big_15"] = "Napotkasz wiele blokujących schodów w tej grze.",
	["tut_big_16"] = "Użyj tego zaklęcia, aby usunąć schody.",
	["tut_big_17"] = "Możesz usunąć powyższe schody, podskakując na poniższych.",
	["tut_big_18"] = "Teraz zmień się w HACKER. HACKER może się teleportować.",
	["tut_big_19"] = "Zbierz tę Manę:",
	["tut_big_20"] = "Użyj tego zaklęcia, aby się teleportować między platformami.",
	["tut_big_21"] = "Podskocz na strzałce w celu teleportacji.",
	["tut_big_22"] = "Twój cel - Wejdź na sam szczyt i złap kulę końcową. Powodzenia!",

	["tut_select"] = "Kliknij w to zaklęcie.",

	["tut_small_init"] = "Podskocz, aby rozpocząć!",
	["tut_small_morph"] = "Podskocz na polu.",
	["tut_small_collect"] = "Zbierz Mana",
	["tut_small_arrow"] = "Podskocz na strzałce.",
	["tut_small_stairs"] = "Podskocz na schodach.",
	["tut_small_pellet"] = "Złap Kulę Końcową!",


}

module.where = {

	["platform"] = "Musi być wykonane na schodach. Nie zadziała na zerowym poziomie ani na parzystych poziomach Zaawansowanej Wieży.",
	["arrow"] = "Musi być wykonane na strzałkach platformy.",
	["stairs"] = "Musi być wykonane na schodach.",
	["above"] = "Musi być wykonane na poniższych schodach, aby zadziałać na powyższe schody. Zadziała też na Mostach.",
	["dynamic"] = "Może zadziałać na powyższe i poniższe schody.",
	["both"] = "Można wykonać na strzałkach platformy albo schodach.",
	["both2"] = "Można wykonać na platformach albo na schodach.",
	["both3"] = "Można wykonać na strzałkach platformy albo na schodach, jeśli masz odpowiednią rangę.",
	["anywhere"] = "Można wykonać gdziekolwiek.",
	["nowhere"] = "To zaklęcie nie wymaga wykonania.",

}

module.guide = {

	["arrow"] = {
		
		["through"] = "Można wykonać na pustym przedziale albo przez nieblokujące schody.",
		["link"] = "Można wykonać na pustym przedziale albo przez nieblokujące schody. Uzyskaj rangę CREATOR, aby użyć w dowolnym nieprzeklętym kierunku.",
		["superforced"] = "Można wykonać na pustym przedziale, albo przez przeciwległe schody. Uzyskaj rangę BANISHED, aby móc wykonywać zaklęcie przez przeklęte przeciwległe schody.",
		["superforcednecro"] = "Można wykonać na pustym przedziale, albo przez przeciwległe schody. Uzyskaj rangę LICH, aby móc wykonywać zaklęcie przez przeklęte przeciwległe schody.",
		["flicker"] = "Można wykonać na pustych przedziałach. Uzyskaj rangę INFIDEL, aby móc wykonywać to zaklęcie na przeklętych przedziałach.",
		["any"] = "Można wykonać na dowolnym nieprzeklętym przedziale.",
		["wall"] = "Można wykonać na dowolnym nieprzeklętym przedziale, bez ściany ani wrót.",
		["forced"] = "Można wykonać na pustym przedziale, albo przez przeciwległe nieprzeklęte schody.",
		["soft"] = "Można wykonać tylko na pustych przedziałach.",
		["soft2"] = "Można wykonać na pustych przedziałach. Uzyskaj rangę ROBBER, aby móc wykonywać to zaklęcie również na zwykłych schodach lub z schodach Ustawką.",
		["hack"] = "Można wykonać tylko na przedziałach z przeciwległymi nieprzeklętymi schodami.",
		["sidepass"] = "Można wykonać na dowolnym nieprzeklętym przedziale bez istniejącego już Obejścia.",
		
	},

	["platform"]= {

		["middle"] = "To zaklęcie nie posiada dodatkowych wymagań.",
		["diag"] = "To zaklęcie zadziała tylko na przekątnych kierunkach.",
		["outer"] = "Można wykonać tylko na zewnętrznych platformach w kierunkach na zewnątrz wieży.",
		["centre"] = "To zaklęcie zadziała na dowolnej normalnej platformie, pod warunkiem, że nie ma na tym poziomie jeszcze Wielkiego Lustra",
		["inner"] = "To zaklęcie zadziała tylko na przekątnych kierunkach wewnątrz wieży",
		["prevolve"] = "Można wykonać w kierunku ruchu wskazówek zegara albo w przeciwnym kierunku.",
		["top"] = "Można wykonać tylko na szczycie wieży.",
	},

	["stairs"] ={

		["cursed"] = "Można wykonać na dowolnych schodach, również przeklętych.",
		["all"] = "Można wykonać na dowolnych schodach. Uzyskaj rangę ANNIHILATOR, aby móc wykonać na przeklętych schodach.",
		["steal"] = "Można wykonać na normalnych schodach i schodach z Ustawką. Uzyskaj rangę HIJACKER, aby móc kraść dowolne nieprzeklęte schody.",
		["onedirection"] = "Można wykonać na normalnych schodach i schodach z Ustawką. Uzyskaj rangę CONTROLLER, aby móc przesuwać dowolne nieprzeklęte schody.",
		["straight"] = "Można wykonać na normalnych schodach i schodach z Ustawką. Uzyskaj rangę CONTROLLER, aby móc przesuwać dowolne nieprzeklęte schody.",
		["rotate"] = "Można wykonać na normalnych schodach i schodach z Ustawką. Uzyskaj rangę CONTROLLER, aby móc obracać dowolne nieprzeklęte schody.",
		["rebuild"] = "Można wykonać na normalnych schodach i schodach z Ustawką. Uzyskaj rangę PROTECTOR, aby móc odbudować dowolne nieprzeklęte schody.",
		["flip"]= "Można wykonać na normalnych albo wywróconych schodach i schodach z Ustawką.",
		["gate"] = "Można wykonać na normalnych schodach i schodach z Ustawką. Uzyskaj rangę PRODIGY, aby móc wykonać na już połączonych schodach.",
		["gatestr"] = "Można wykonać na normalnych schodach i schodach z Ustawką. Uzyskaj rangę PRODIGY, aby móc wykonać na już połączonych schodach.",
		["gaterot"] = "Można wykonać na normalnych schodach i schodach z Ustawką. Uzyskaj rangę PRODIGY, aby móc wykonać na już połączonych schodach.",
		["twist"] = "Można wykonać na normalnych schodach i schodach z Ustawką. Uzyskaj rangę TRANSFORMER, aby móc wykonać na już splątanych schodach.",
		["twiststr"] = "Można wykonać na normalnych schodach i schodach z Ustawką. Uzyskaj rangę TRANSFORMER, aby móc wykonać na już splątanych schodach.",
		["twistrot"] = "Można wykonać na normalnych schodach i schodach z Ustawką. Uzyskaj rangę TRANSFORMER, aby móc wykonać na już splątanych schodach.",
		["spin"] = "Można wykonać na normalnych schodach i schodach z Ustawką. Uzyskaj rangę NOMAD, aby móc obracać dowolne nieprzeklęte schody.",
		["drift"] = "Można wykonać na normalnych schodach i schodach z Ustawką. Uzyskaj rangę NOMAD, aby móc dryfować już zdryfowane schody.",
		["escalator"] = "Można wykonać tylko na normalnych schodach i schodach z Ustawką.",
		["oneway"] = "Można wykonać tylko na normalnych schodach i schodach z Ustawką.",
		["revolve"] = "Można wykonać tylko na normalnych schodach i schodach z Ustawką.",
		["normalrig"] = "Można wykonać tylko na normalnych schodach i schodach z Ustawką.",
		["corkscrew"] = "Można wykonać tylko na normalnych schodach i schodach z Ustawką."

	},

	["above"] = {

		["cursed"] = "Można wykonać pod normalnymi albo przeklętymi schodami i schodami z Ustawką.",
		["all"] = "Można wykonać pod dowolnymi schodami. Uzyskaj rangę ANNIHILATOR, aby móc wykonać pod przeklętymi schodami.",
		["steal"] = "Można wykonać pod normalnymi schodami i schodami z Ustawką. Uzyskaj rangę HIJACKER, aby móc kraść dowolne nieprzeklęte schody.",
		["flip"]= "Można wykonać pod normalnymi albo wywróconymi schodami i schodami z Ustawką.",
		["onedirection"] = "Można wykonać pod normalnymi schodami i schodami z Ustawką. Uzyskaj rangę CONTROLLER, aby móc przesuwać dowolne nieprzeklęte schody.",
		["slide"] = "To zaklęcie pozwala Ci ominąć dowolne blokujące nieprzeklęte schody.",
		["normalrig"] = "Można wykonać tylko pod normalnymi schodami i schodami z Ustawką",

	},

	["dynamic"] = {
		
		['flip'] = "Można wykonać pod normalnymi albo wywróconymi schodami i schodami z Ustawką. Jeśli zaklęcie nie zadziała na powyższe schody, zostanie ono automatycznie wykonane na poniższych.",
		['normalrig'] = "Można wykonać na normalnych schodach i schodach z Ustawką. Zaklęcie zadziała na poniższe i na powyższe schody.",
		['slide'] = "Można wykonać tylko na normalnych schodach i schodach z Ustawką. Jeśli powyżej znajdują się blokujące schody, zostaną one usunięte.",
	},

	["both"] = {
		
		['restore'] = "Można wykonać na niezwyczajnych schodach albo na strzałkach platformy z dołączonymi niezwyczajnymi schodami. Uzyskaj rangę ADMIRAL aby naprawiać przeklęte schody i klątwy.",
		['deltwists'] = "Można wykonać na splątanych schodach albo na strzałkach platformy z dołączonymi splątanymi schodami. Uzyskaj rangę COMBINER aby rozplątać schody rozłączone z platformą",
		['ghosted'] = "Można wykonać na schodach albo na strzałkach platformy z dołączonymi schodami typu: normalne, duchowe albo schody z Ustawką.",
		["flatten"] = "Można wykonać na przedziałach z przeciwległymi normalnymi schodami albo schodami z Ustawką. To zaklęcie zadziała również na schodach.",
		
		["archpatron"] = "Zaklęcia PATRON Stwórz (gdy użyte na strzałkach platformy) albo Skurcz (gdy użyte na schodach)",
		["archarchon"] = "Zaklęcia ARCHON Wrota Platformy (gdy użyte na strzałkach platformy) albo Wrota (gdy użyte na schodach)",
		["archthief"] = "Zaklęcia THIEF Umiejscowij (gdy użyte na strzałkach platformy) albo Skradnij (gdy użyte na schodach)",
		["archnecro"] = "Zaklęcia NECROMANCER Stórz Podwójne (gdy użyte na strzałkach platformy) albo Usuń Duszę (gdy użyte na schodach)",
		["archhacker"] = "Zaklęcia HACKER Przywołanie Przeciwległych (gdy użyte na strzałkach platformy) albo Ruchome Schody (gdy użyte na schodach)",
		["archkeeper"] = "Zaklęcia KEEPER Napraw (gdy użyte na strzałkach platformy) albo Przesuń (gdy użyte na schodach)",
		["archsplicer"] = "Zaklęcia SPLICER Podziel (gdy użyte na strzałkach platformy) albo Połącz (gdy użyte na schodach)",
		["archwicked"] = "Zaklęcia WICKED Ściana bez Mostu (gdy użyte na strzałkach platformy) albo Zniszcz (gdy użyte na schodach)",
		["archjoker"] = "Zaklęcia JOKER Stórze Oszukane (gdy użyte na strzałkach platformy) albo Wywróć (gdy użyte na schodach)",
		["archspectre"] = "Zaklęcia SPECTRE Stwórz Tymczasowe (gdy użyte na strzałkach platformy) albo Sublimacja (gdy użyte na schodach)",
		["archreaver"] = "Zaklęcia REAVER Stwórz Zwierciadlane (gdy użyte na strzałkach platformy) albo Schody Jednokierunkowe (gdy użyte na schodach)",
		["archheretic"] = "Zaklęcia HERETIC Klątwa Przedziału bez Mrocznego Skoku (gdy użyte na strzałkach platformy) albo Przeklnij Schody (gdy użyte na schodach)",

	},

	['both2'] = {
		
		['delsplits'] = "Może być wykonane na Połączonych Schodach. Uzyskaj rangę DISCIPLE, aby móc wykonać to zaklęcie na platformach w celu usunięcia z nich Wrót.",

		["archgremlin"] = "Zaklęcia GREMLIN Zakręcona Platforma (gdy użyte na platfromie) albo Zakręcone Schody (gdy użyte na schodach)",
		["archdrifter"] = "Zaklęcia DRIFTER Winda (gdy użyte na platfromie) albo Losowo Dryfuj Schody (gdy użyte na schodach)",
	},
	['both3'] = {
		["soft2"] = "Można wykonać na pustych przedziałach. Uzyskaj rangę ROBBER, aby móc wykonywać to zaklęcie również na zwykłych schodach lub z schodach Ustawką.",
	},

	['anywhere'] = {
		['anywhere'] = "To zaklęcie można wykonać w dowolnym miejscu",
	},

	["nowhere"] = {
		['slide'] = "To zaklęcie nie wymaga wykonania.",

	},

}



module.spells.manacosts = {
	"0 Mana",
	"1 Mana",
	"2 Mana",
	"3 Mana",
	"4 Mana", 
	"0 Mana + schody",
	"1 Mana + schody",
	"2 Mana + schody",
	"3 Mana + schody", 
	"", 
	"10 Mana" 
}

module.spells.tokencosts = {

	"1 Żeton",
	"2 Żetony",
	"3 Żetony",

	["chameleonrigevent"] = "2 Multi Żetony",
	["unlock"] = "(odblokuj za 3 Żetony)",
}

module.serverfeedback = {

	--failed spell selection (after click)
	--client errors
	["lockedspell"] = "To zaklęcie jest zablokowane!",
	["nomana"] = "Za mało Mana!",
	["notokens"] = "Za mało Żetonów!",
	["notinbasic"] = "Zdarzenia i Ustawki nie mogą być rzucane w Podstawowej Wieży.",
	["coolwait"] = "Nie możesz teraz rzucać zaklęć Wydarzeniowych i Ustawek.", --ultimate cooldown
	["nomirror"] = "Musisz być połączony z Duchem, aby chodzić po Lustrach.",
	["noreflected"] = "To zaklęcie nie może być użyte, gdy jesteś Odbity(a).",
	["stashfull"] = "Twój zasobnik na schody jest pełny.",
	["stashempty"] = "Musisz ukraść schody, zanim rzucisz to zaklęcie.",
	["regenused"] = "Zaklęcie Odzyskania Many zostało już użyte podczas tej wspinaczki.",
	["notdefault"] = "Drony muszą być w trybie domyślnym, aby móc rzucić to zaklęcie.",
	["ultwait"] = "Inne zaklęcie zdarzeniowe jest właśnie wykonywane, proszę czekać.",
	["oneoverload"] = "Nie możesz mieć wielu Przeładowań Many aktywnych jednocześnie.",
	["nounion"] = "Nie możesz teraz użyć zaklęcia Unii z Duchem.", --when possessed, reflected or hypnotised

	--spell switcher fails
	["nomuggle"] = "Myślałeś(aś), że są tajemne ostateczne zaklęcia klasy MUGGLE, ale niestety nie.",
	["nonone"] = "Myślałeś(aś), że są tajemne ostateczne zaklęcia klasy NONE, ale niestety nie.",
	["nounlocks"] = "Odblokuj wszystkie bazowe zaklęcia, aby mieć dostęp do ostatecznych zaklęć!",

	--trigger switch fails
	["noflyarch"] = "Nie możesz latać jako Architect, kiedy jesteś Opętany(a), Zahipnotyzowany(a) albo Odbity(a).",
	["noflyarchperm"] = "Nie możesz latać jako Architect, kiedy jesteś Opętany(a), Zahipnotyzowany(a) albo Odbity(a).",
	["noblackhole"] = "Nie używać Czarnej Dziury, kiedy jesteś Opętany(a), Zahipnotyzowany(a) albo Odbity(a).",
	["noblackholeperm"] = "Nie używać Czarnej Dziury, kiedy jesteś Opętany(a), Zahipnotyzowany(a) albo Odbity(a).",

	--server errors (unlikely to show)
	["possessed"] = "Nie możesz używać zaklęć, gdy jesteś opętany(a).",
	["onlyracers"] = "Tylko gracze w wyścigu mogą rzucać zaklęcia.",
	["spelllock"] = "Nie możesz teraz rzucać zaklęć.", --spell lock is active during custom grid changes
	["nothere"] = "Nie możesz używać tego zaklęcia w samouczku.",
	["cancelfirst"] = "Najpierw anuluj aktywne zaklęcie...", --cant start tutorial with spell active
	["unknown"] = "Nierozpoznany błąd", --this should not show for normal players, only exploiters

	--failed spell exectution (after jump) -- shared for all alignments
	["normalrig"] = "To zaklęcie działa tylko na normalne schody i schody z Ustawką.",
	["cursed"] = "Te schody są przeklęte.",
	["cursed2"] = "Przeciwległe przeklęte schody są na drodze.",
	["blocked"] = "Ten przedział jest przeklęty.",
	["locked"] = "Te schody są zablokowane.",
	["platformlocked"] = "Platforma docelowa jest zablokowana.",
	["noway"] = "Schody są na drodze. (mogą być niewidzialne)",
	["noway2"] = "Przeciwległe schody są na drodze. (mogą być niewidzialne)",
	["wrongdirection"] = "Tego zaklęcia nie można użyć w tym kierunku.",
	["nostairs"] = "Tu nie ma schodów.", 
	["noground"] = "Tego zaklęcia nie można używać na zerowym poziomie.",
	["oddonly"] = "Tego zaklęcia nie można używać na tym poziomie.", --pro tower
	["noabove"] = "Nie ma schodów bezpośrednio nad Tobą.",

	--alignment specific failed spell exectution (after jump)
	--patron fails
	["link"] = "Most już tu jest.",
	["toponly"] = "Zaklęcie 'Przywołaj Kulę Końcową' można tylko użyć na sczycie wieży.",
	["creator"] = "Uzyskaj rangę CREATOR, aby móc tworzyć mosty w dowolnym kierunku.",
	["protector"] = "Uzyskaj rangę PROTECTOR, aby móc odbudowywać dowolne nieprzeklęte schody.",

	--joker fails
	["noflip"] = "Tylko normalne, wywrócone albo schody z Ustawką mogą być wywrócone.",

	--wicked fails
	["wall"] = "Ściana już tu jest.",
	["annihilator"] = "Uzyskaj rangę ANNIHILATOR, aby móc niszczyć przeklęte schody.",

	--spectre fails
	["noghost"] = "To zaklęcie działa tylko na normale, duchowe albo schody z Ustawką.",

	--keeper fails
	["normal"] = "Te schody są już normalne.", --keeper restore fail
	["norestore"] = "Obejścia i Spirale THIEF nie mogą być naprawiane.",
	["controller"] = "Uzyskaj rangę CONTROLLER, aby móc przesuwać dowolne nieprzeklęte schody.",
	["admiral2"] = "Uzyskaj rangę ADMIRAL, aby móc przywracać przeklęte schody.",
	["admiral"] = "Uzyskaj rangę ADMIRAL, aby móc usuwać klątwy.",
	["wrongspiralmove"] = "Spiralne schody nie mogą być przesunięte w głąb mapy.",
	["blockedmove"] = "Nie da się przesunąć schodów, w docelowym przedziale jest klątwa.",
	["lockedmove"] = "Nie da się przesunąć schodów, w docelowym przedziale są zablokowane schody.",
	["wrongmove"] = "Nie można przesuwać schodów poza teren rozgrywki.",

	--thief fails
	["robber"] = "Uzyskaj rangę ROBBER, aby używać tego zaklęcia na schodach.",
	["hijacker"] = "Uzyskaj rangę HIJACKER, aby móc kraść dowolne nieprzeklęte schody.",
	["pass"] = "Obejście już tu jest.",

	--hacker fails
	["noblink"] = "Możesz przenikać tylko przez blokujące schody.",
	["noblink2"] = "Nie możesz przenikać, gdy poniższe schody nie sięgają platformy.",

	--archon fails
	["disciple"] = "Uzyskaj rangę DISCIPLE, aby móc usuwać Wrota platform.",
	["prodigy"] = "Uzyskaj rangę PRODIGY, aby móc przekierowywać Wrota schodów.",
	["cantgate"] = "Ten kierunek jest zablokowany.", --for archon gates
	["failedgate"] = "Nie udało się otworzyć Wrót",
	["nogate"] = "Te schody nie są połączone.",

	--drifter fails
	["nomad1"] = "Uzyskaj rangę NOMAD, aby móc obracać dowolnymi nieprzeklętymi schodami.",
	["nomad2"] = "Uzyskaj rangę NOMAD, aby móc dryfować już zdryfowane schody.",
	["traveller"] = "Uzyskaj rangę TRAVELLER, aby móc dopalać windy.",
	["strider"] = "Uzyskaj rangę STRIDER, aby móc podwójnie dopalać windy.",
	["noboost"] = "Ta winda ma już maksymalne dopalenie.",
	["noupplatform"] = "Nie można dopalić windy, brak powyższych platform.",
	["nospin"] = "Nie możesz zakręcić spiralnymi schodami ani objeściami.",

	--heretic fails
	["infidel"] = "Uzyskaj rangę INFIDEL, aby móc skakać przez przeklęte przedziały.",
	["banished"] = "Uzyskaj rangę BANISHED, aby móc demolować przeciwległe przeklęte schody.",
	["nocurse"] = "Tylko normalne, przeklęte i schody z Ustawką mogą być przeklęte.",
	["lockedinter"] = "Ten przedział jest zablokowany.", --failed flicker attempt (ie.2 heretics at the same time)

	--splicer fails
	["transformer"] = "Uzyskaj rangę TRANSFORMER, aby móc splątać już splątane schody.",
	["notwist"] = "Te schody nie są splątane.", --splicer restore fail
	["failedtwist"] = "Splątanie się nie powiodło.",

	--reaver fails
	["replica"] = "Uzyskaj rangę REPLICA, aby móc się rozłączać z Duchem.",--*
	["duplicatemirror"] = "Na tym poziomie Lustro już jest.",

	--necromancer fails
	["skeleton"] = "Uzyskaj rangę SKELETON, aby usuwać klątwy tym zaklęciem.",
	["lich"] = "Uzyskaj rangę LICH, aby móc demolować przeciwległe przeklęte schody.",
	["nothingtocopy"] = "Zaklęcie nie ma niczego do skopiowania na żadnej z platform.",

	--gremlin fails

	--chameleon fails

	--architect fails

	--keeper and spectre shared
	["noreshuffle"] = "Najpierw wybierz tryb przetasowania!",
	--thief and reaver shared
	["nopass"] = "To zaklęcie można używać tylko na obrzeżach wieży.", 
	--necromancer and reaver shared (bridges and small mirrors)
	["noplatform"] = "W tym kierunku nie ma platformy.",
	--archon and splicer shared
	["blockedplit"] = "Docelowy przedział jest przeklęty.",
	["cursedtarget"] = "W docelowym przedziale są przeklęte schody.",
	["wrongplace"] = "Połączone schody muszą znajdować się wewnątrz wieży.", 

	--spell executed successfuly
	["boosted"] = "Winda dopalona!",
	["overstarted"] = "Przeładowanie Mana aktywne!",
	["overended"] = "Przeładowanie Mana skończone.",
	["unlocked"] = "Zaklęcie odblokowane!",

	--morph fails 	
	["noobchameleon"] = "Skończ samouczek, aby móc używać klasy CHAMELEON.",
	["chamtutorial"] = "Klasy CHAMELEON nie można używać w samouczku.",
	["champossessed"] = "Klasy CHAMELEON nie można używać, będąc opentanym(ą).",
	["chamhypnotised"] = "Klasy CHAMELEON nie można używać, będąc zahipnotyzowanym(ą).",
	["chamreflected"] = "Klasy CHAMELEON nie można używać będąc odbitym(ą).",
	["bannedclass"] = "Klasa %s nie może być używana w Podstawowej Wieży.",

	--rig activation
	["keeperrig"] = "Schody się przemieszczają!",
	["hackerrig"] = "Usterka!",
	["jokerrig"] = "Schody się wywracają!",
	["wickedrig"] = "Schody się zapadają!",
	["spectrerig"] = "Sublimacja!",
	["notspectrerig"] = "Schody nie uległy sublimacji!",
	["patronrig"] = "Otrzymano 1 Mana, dzięki uprzejmości %s!",
	["thiefrig"] = "%s ukradł(a) 1 Mana!",
	["mythiefrig"] = "Ukradziono 1 Mana od %s",
	["notthiefrig"] = "%s nie jest już klasą THIEF - nie ukradziono Mana.",
	["leftthiefrig"] = "THIEF opuścił grę - nie ukradziono Mana.",
	["hereticrig"] = "Opętanie!",
	["archonrig"] = "Teleport Fazowy!",
	["drifterrig"] = "Schody zawirowały!",
	["splicerrig"] = "Schody się splatają!",
	["necrorig"] = "Schody zanikają!",
	["reaverrig"] = "Odbicie!",
	["gremlinrig"] = "Hipnoza!",
	["reveal"] = "Odkryłeś(aś) niewidzialne schody!",

	--mana share
	["2minshare"] = "Wymagane minimum 2 Mana...",
	["noshare"] = "Brak graczy w pobliżu do otrzymania Mana...",
	["noinf"] = "Nie możesz się dzielić nieskończoną Maną!",
	["toomuch"] = "%s ma już maksimum Mana!",
	["shared"] = "Przekazałeś(aś) Mana dla %s!",
	["received"] = "%s przekazał(a) ci Mana!",

	--mana purchase
	["maxmana"] = "Twoja Mana jest już na maksymalnym poziomie!",
	["nopurchase"] = "Nie potrzebujesz kupować Mana w samouczku!",
	["limitset"] = "Masz aktywny ogranicznik Many. Zakup powstrzymany.", --for refill mana

	--race
	["race"] = "Podskocz tutaj, aby rozpocząć nowy wyścig.",
	["archrace"] = "Architekci nie mogą brać udziału w wyścigu.",
	["toolate"] = "Wyścig już rozpoczęty, spróbuj ponownie później.",

	--music jukebox
	["music"] = "Zmieniono muzykę!",
	["nomusic"] = "Nie udało się wczytać muzyki.",

	--prompts
	["morph"] = "Podskocz tutaj, aby stać się klasą %s!",

	--misc
	["secret"] = "Odnaleziono sekret!",
	["noteleport"] = "Teleport nieudany!", 

	--codes
	["nocode"] = "Najpierw wpisz kod.",
	["invalid"] = "Ten kod jest nieprawidłowy.",
	["old"] = "Ten kod nie jest już aktywny.",
	["basic_arch"] = "Nie możesz użyć demo Architekta w podstawowej wieży.",
	["accepted"] = "Kod przyjęty.",
	["used"] = "Ten kod był już użyty w przeszłości.",

	--free demos
	["tryspectre"] = "SPECTRE odblokowany na 10 minut. Nie opuszczaj serwera.",
	["endspectre"] = "SPECTRE demonstracja zakończy się za minutę!",
	["trycham"] = "CHAMELEON odblokowany na 10 minut. Nie opuszczaj serwera.",
	["endcham"] = "CHAMELEON demonstracja zakończy się za minutę!",
	["trymana"] = "Większy Zasobnik Many odblokowany na 10 minut. Nie opuszczaj serwera.",
	["endmana"] = "Większy Zasobnik Many demonstracja zakończy się za minutę!",
	["tryarch"] = "Architekt bez okularów VR odblokowany na 10 minut. Nie opuszczaj serwera.",
	["endarch"] = "Architekt bez okularów VR demonstracja zakończy się za minutę!",

	--postbox
	["tooshort"] = "Twoja wiadomość była za krótka i nie została wysłana.",
	["sent"] = "Twoja wiadomość została wysłana. Dziękujemy!",

	--game pass purchased
	["new20pass"] = "Zwiększono limit Many!",
	["newchampass"] = "Możesz teraz zmieniać klasy podczas wspinaczki!",
	["newarchpass"] = "Możesz teraz stać się ARCHITEKTEM!",
	["newspectrepass"] = "Możesz teraz stać się SPECTRE!",

	--game pass gifting
	['notingame'] = "Gracz opuścił grę. Nie możesz podarować przepustki.",
	['alreadyowns'] = "Gracz posiada już tę przepustkę.",

	--custom tower feedbacks
	["notinrace"] = "Nie możesz uruchomić trybu niekończącego się podczas wyścigu!",
	["notinreg"] = "Nie możesz uruchomić trybu niekończącego się podczas regeneracji!",
	["infinite"] = "Serwer jest teraz w trybie niekończącym się!",
	["classic"] = "Serwer jest teraz w trybie klasycznym.",
	["casual"] = "Zwykli gracze mogą teraz rzucać zaklęcia!",
	["nocasual"] = "Zwykli gracze nie mogą teraz rzucać zaklęć.",
	["purge"] = "Czystka spowoduje regenerację w trybie klasycznym!",
	["nopurge"] = "Czystka nie spowoduje regeneracji w trybie klasycznym!",
	["noevens"] = "Parzyste poziomy są teraz ograniczone.",
	["evens"] = "Parzyste poziomy są teraz nieograniczone.",
	["orbmoves"] = "Kula Końcowa będzie się poruszać samoistnie!",
	["orbstopped"] = "Kula Końcowa nie będzie się już poruszać samoistnie!",
	["infreg"] = "Wieża się zregeneruje po skończonym wyścigu trybu niekończącego się!",
	["noinfreg"] = "Wieża się nie zregeneruje po skończonym wyścigu trybu niekończącego się!",
	["drones"] = "Małe drony aktywne!",
	["nodrones"] = "Małe drony wyłączone!",
	["dronefix"] = "Drony będą naprawiać schody!",
	["nodronefix"] = "Drony nie będą naprawiać schodów!",
	["droneunlock"] = "Drony będą usuwać klątwy!",
	["nodroneunlock"] = "Drony nie będą usuwać klątw!",
	["droneuncurse"] = "Drony będą naprawiać przeklęte schody!",
	["nodroneuncurse"] = "Drony nie będą naprawiać przeklętych schodów!",
	["dronemove"] = "Drony będą przesuwać schody w trybie domyślnym!",
	["nodronemove"] = "Drony nie będą przesuwać schodów w trybie domyślnym!",
	["dronespin"] = "Drony będą obracać schody w trybie domyślnym!",
	["nodronespin"] = "Drony nie będą obracać schodów w trybie domyślnym!",
	["noinput"] = "Wprowadź dane!",
	["nonumber"] = "Wprowadź liczbę!",
	["notrace"] = "Nie możesz zmienić wysokości wieży podczas wyścigu!",
	["notultimate"] = "Nie możesz zmienić wysokości wieży podczas wydarzeń!",
	["notregen"] = "Nie możesz zmienić wysokości wieży podczas regeneracji!",
	["wait"] = "Zmiana wysokości wieży, proszę czekać...",
	["duration"] = "Długość wyścigu zmieniona (nie dotyczy aktualnego wyścigu)",
	["init"] = "Początkowe opóźnienie niekończącej się wieży zmienione.",
	["reduction"] = "Czas redukcji zmieniony.",
	["mininf"] = "Minimalny czas opóźnienia zmieniony.",
	["cooldown"] = "Pauza na Rig i wydarzenia zmieniona.",
	["speed"] = "Prędkość małych dronów zmieniona.",
	["spin"] = "Długość rzucania zaklęć przez małe drony zmieniona.",
	["max"] = "Maksymalna docelowa ilość schodów zmieniona.",
	["min"] = "Minimalna docelowa ilość schodów zmieniona.",
	["curse"] = "Szansa dronów na przeklęte schody zmieniona.",
	["block"] = "Szansa dronów na klątwy zmieniona.",

}

module.serverbroadcast = {
	
	["pranked"] = "%s zrobił(a) sobie żart z %s!",
	["found"] = "%s znalazł(a) niewidzialne schody należące do %s!",
	["disco"] = "%s tańczy w rytm muzyki zapodanej przez %s.",
	["trap"] = "%s wpadł(a) w pułapkę %s",
	["obby"] = "%s wypróbowuje obby stworzone przez %s.",
	["default"] = "Drony są teraz w trybie domyślnym.",
	["reg"] = "Wieża się regeneruje.",
	["done"] = "Regeneracja zakończona.",
	["union"] = "%s połączył(a) się z duchem!",
	["eliminated"] = "%s został(a) wyeliminowany(a).",
	["won"] = "%s wygrał(a) wyścig!",
	["nojoin"] = "Wyścig domknięty, nowi gracze nie mogą już dołączyć.",
	["safety"] = "Ktoś zmienił wysokość wieży; ten wyścig się nie rozpocznie.",
	["leader"] = "%s objął/objeła prowadzenie!",
	["toolate"] = "Nikt nie ukończył wyścigu w czasie!",
	["over"] = "Wyścig skończony!",
	["newrace"] = "%s rozpoczął(ęła) nowy wyścig. Dołącz no niego/niej!",
	["joined"] = "%s dołączył(a) do wyścigu!",
	["2min"] = "Nikt nie podjął wyzwania rzuconego przez %s!",
	["infstart"] = "Wyścig Niekończącej się Wieży rozpoczęty!",

}

--NEW (redone)
module.switchon = {

	["JOKER1"] = "Nie będziesz odkrywać niewidzialnych schodów.",
	["WICKED1"] = "Nie będziesz aktywować Ustawek WICKED znajdujących się poniżej.",
	["KEEPER1"] = "Nie będziesz aktywować Ustawek KEEPER znajdujących się poniżej.",
	["SPECTRE1"] = "Nie będziesz aktywować Ustawek SPECTRE znajdujących się poniżej.",
	["HACKER1"] = "Niewrażliwość na ruchome schody aktywna.",
	["HACKER2"] = "Niewrażliwość na ruchome schody i Ustawki HACKER aktywna.",
	["ARCHON1"] = "Tylko Wrota do góry będą Cię przenosić.",
	["DRIFTER1"] = "Nie będziesz aktywować Ustawek DRIFTER znajdujących się poniżej.",
	["SPLICER1"] = "Nie będziesz aktywować Ustawek SPLICER znajdujących się poniżej.",
	["NONE"] = "Czarna dziura aktywna!",

}

module.switchoff = {

	["JOKER1"] = "Będziesz odkrywać niewidzialne schody.",
	["WICKED1"] = "Będziesz aktywować Ustawki WICKED znajdujące się poniżej.",
	["KEEPER1"] = "Będziesz aktywować Ustawki KEEPER znajdujące się poniżej.",
	["SPECTRE1"] = "Będziesz aktywować Ustawki SPECTRE znajdujące się poniżej.",
	["HACKER1"] = "Niewrażliwość na ruchome schody wyłączona.",
	["HACKER2"] = "Niewrażliwość na ruchome schody i Ustawki HACKER wyłączona.",
	["ARCHON1"] = "Wszystkie Wrota (z wyjątkiem w dół) będą Cię przenosić.",
	["DRIFTER1"] = "Będziesz aktywować Ustawki DRIFTER znajdujące się poniżej.",
	["SPLICER1"] = "Będziesz aktywować Ustawki SPLICER znajdujące się poniżej.",
	["NONE"] = "Czarna dziura wyłączona!",

}
--END NEW

local timedSpell = "%s właśnie rzucił(a) zaklęcie %s!"

module.timedspells = {}


module.eventspells = {

	["patronrigevent"] = "%s właśnie zapodał(a) Ustawkę Podarunek na wszystkie normalne schody.",
	["patronevent"] = "%s przeładował(a) wieżę normalnymi schodami!",
	["patronaltevent"] = "%s skurczył(a) wszystkie normalne schody!",

	["jokerrigevent"] = "%s właśnie zapodał(a) Ustawkę Wywrócenie na wszystkie normalne schody.",
	["jokerevent"] = "%s schował(a) wszystkie normalne schody!",
	["jokeraltevent"] = "%s wywrócił(a) wszystkie normalne schody!",

	["wickedrigevent"] = "%s właśnie zapodał(a) Ustawkę Zniszczenie na wszystkie normalne schody.",
	["wickedevent"] = "%s zniszczył(a) wszystkie normalne schody!",
	["wickedaltevent"] = "%s zniszczył(a) WSZYSTKIE schody!",

	["keeperrigevent"] = "%s właśnie zapodał(a) Ustawkę Przesunięcie na wszystkie normalne schody.",
	["keeperevent"] = "%s przetasował(a) wszystkie normalne schody!",
	["keeperaltevent"] = "%s naprawił(a) wszystkie schody!",

	["spectrerigevent"] = "%s właśnie zapodał(a) Ustawkę Losowa Sublimacja na wszystkie normalne schody.",
	["spectreevent"] = "%s przetasował(a) wszystkie normalne schody w trybie sublimacji!",
	["spectrealtevent"] = "%s sublimował(a) wszystkie schody!",

	["hackerrigevent"] = "%s właśnie zapodał(a) Ustawkę Usterka na wszystkie normalne schody.",
	["hackerevent"] = "%s zamienił(a) wszystkie normalne schody w ruchome schody w losowym kierunku!",
	["hackeraltevent"] = "%s zamienił(a) wszystkie normalne schody w ruchome schody w górę!",

	["thiefrigevent"] = "%s właśnie zapodał(a) Ustawkę Złodziejstwo na wszystkie normalne schody.",
	["thiefevent"] = "%s rozpłaszczył(a) wszystkie normalne schody w Ruchome Schody!",
	["thiefaltevent"] = "%s stworzył(a) obejścia wokół wieży na każdym poziomie!",

	["archonrigevent"] = "%s właśnie zapodał(a) Ustawkę Faza na wszystkie normalne schody.",
	["archonevent"] = "%s utworzył(a) losowe poziome połączenia na wszystkich normalnych schodach!",
	["archonaltevent"] = "%s utworzył(a) pionowe połączenia na wszystkich normalnych schodach!",

	["drifterrigevent"] = "%s właśnie zapodał(a) Ustawkę Obrót na wszystkie normalne schody.",
	["drifterevent"] = "%s zdryfował(a) wszystkie normalne schody!",
	["drifteraltevent"] = "%s podniósł(a) wszystkie normalne schody!",

	["hereticrigevent"] = "%s właśnie zapodał(a) Ustawkę Opętanie na wszystkie normalne schody.",
	["hereticevent"] = "%s utworzył(a) schizmy na wszystkich normalnych schodach!",
	["hereticaltevent"] = "%s przeklął(a) wszystkie normalne schody!",

	["splicerrigevent"] = "%s właśnie zapodał(a) Ustawkę Zaplątanie na wszystkie normalne schody.",
	["splicerevent"] = "%s splątał(a) wszystkie normalne schody!",
	["spliceraltevent"] = "%s rozdzielił(a) wszystkie normalne schody!",

	["necromancerrigevent"] = "%s właśnie zapodał(a) Ustawkę Zanikanie na wszystkie normalne schody.",
	["necromancerevent"] = "%s przeładował(a) wieżę bezdusznymi schodami!",
	["necromanceraltevent"] = "%s zamienił(a) wszystkie normalne schody w bezduszne schody!",

	["gremlinrigevent"] = "%s właśnie zapodał(a) Ustawkę Hipnoza na wszystkie normalne schody.",
	["gremlinevent"] = "%s zakręcił(a) wszystkimi normalnymi schodami!",
	["gremlinaltevent"] = "%s przeładował(a) wieżę schodami tramwajowymi!",

	["reaverrigevent"] = "%s właśnie zapodał(a) Ustawkę Odbicie na wszystkie normalne schody.",
	["reaverevent"] = "%s zamienił(a) wszystkie normalne schody w jednokierunkowe schody!",
	["reaveraltevent"] = "%s zamienił(a) wszystkie normalne schody w lustrzane schody!",

	["newmode"] = "%s zamienił(a) drony w tryb %s!",

	["chameleonrigevent"] = "%s właśnie zapodał(a) Losową Ustawkę na wszystkie normalne schody."
}

module.spells.extras = {

	["Prompt"] = "Kliknij na zaklęcie poniżej, aby dowiedzieć się więcej",
	["Title1"] = "Podstawowe zaklęcia",
	["Title2"] = "Unikalne zaklęcia ostateczne",
	["Title3"] = "Wspólne zaklęcia ostateczne i podstawowe",
	["ManaCost"] = "Koszt Mana: %s", 
	["TokenCost"] = "Koszt żetonów: %s", 
	["Special"] = "Specjalne wymagania: %s",
	["Execution"] = "Wykonanie: %s",
	["Description"] = "Opis: %s",
	["basic"] = "Podstawowe",
	["ultimate"] = "Ostateczne",
	["unlock"] = "0 (3 aby odblokować)",
	["none"] = "Brak wymagań specjalnych",
	
	["LeftHand"] = "Lewa Dłoń",
	["RightHand"] = "Prawa Dłoń",

}

module.gui.mana = {
	
	["mana"] = "MANA",
	["ghost"] = "DUCH",
	["spirit"] = "SPIRIT", --only for spirit spectres
	["welcome"] = "WITAMY",
	["drones"] = "DRONY",
	["orb"] = "KULA",
	["refill"] = "WYPEŁNIENIE",
	["overload"] = "PRZEŁADOWANIE",
	["steal"] = "KRADZIEŻ",
	["gift"] = "DAR",
	["share"] = "PODARUNEK",
	["prank"] = "ŻART",
	["possession"] = "OPĘTANIE",
	["ritual"] = "RYTUŁAŁ",
	["purge"] = "CZYSTKA",
	["blessing"] = "BŁOGOSŁAWIEŃSTWO",
	["stash"] = "ZAPAS",
	["backdoor"] = "FURTKA",
	["chamber"] = "KOMNATA",
	["base"] = "KOSZARY",
	["circus"] = "CYRK",
	["shelter"] = "SCHRON",
	["haven"] = "PRZYSTAŃ",
	["study"] = "PRACOWNIA",
	["nether"] = "MGŁA",
	["guild"] = "GILDIA",
	["nexus"] = "BANICJA",
	["oasis"] = "OAZA",
	["hub"] = "CENTRUM",
	["mirror"] = "LUSTRO",
	["grave"] = "GRÓB",
	["shack"] = "CHAŁUPA",
	["regen"] = "ODZYSK",
	["optimus"] = "OPTIMUS",
	["tutorial"] = "SAMOUCZEK",--player mana is drained upon starting tutorial

}


module.gui.gameover.extras = {

	["possessed"] = "Ach ci Heretycy!",
	["hypnotised"] = "Gdzie ja jestem?",
	["reflected"] = "Wypuść mnie!",
	["new"] = "Nowa ranga zdobyta - %s",
	["record"] = "NOWY REKORD!",
}

module.gui.gameover.raceplacements = {
	"WYGRAŁEŚ(AŚ) WYŚCIG!",
	"DRUGIE MIEJSCE!",
	"TRZECIE MIEJSCE!",
	"Czwarte miejsce.",
	"Piąte miejsce.",
	"Szóste miejsce.",
	"Siódme miejsce.",
	"Ósme miejsce.",
	"Dziewiąte miejsce.",
	"Dziesiąte miejsce.",
	"Jedenaste miejsce.",
	"Dwunaste miejsce.",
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
