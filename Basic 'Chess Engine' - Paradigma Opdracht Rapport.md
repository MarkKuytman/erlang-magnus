# Basic 'Chess Engine' - Paradigma Opdracht Rapport

Geschreven door: Mees van Aarsen (2136201)
Datum: 13-03-2026
Klas: ITA-CNI-A-f

## Inleiding

Dit rapport, samen met de opgeleverde code, dient als een inzage in de mijn onderzoek naar functionele concepten binnen de aangereikte programmeertaal; 'Erlang'.
De keuze voor Erlang kwam voort uit het gebrekkig interesse vanuit de rest van de klas, ik vond dat het een leuk idee om wat compleet anders te gebruiken dan de rest.

## Onderzoeken

Binnen dit hoofdstuk worden onderzoeken naar de centraal staande functionele concepten binnen de programmeertaal Erlang. De functionele concepten in de aangereikte lijst op de 'APP' Docusaurus website is als leidraad gebruikt.
_(Opdracht Functioneel Paradigma | Algoritmes, Paradigma’s en Programmeertalen, z.d.)_

### Pure functions

Per definitie van een 'pure function' verwacht men dat als men dezelfde input geeft altijd dezelfde output verwacht.
_(Wikipedia, 2025)_

Dit is niet een gegeven in Erlang, afhankelijk van de opzet betreffend concurrency kunnen functies mogelijk data delen. Zodra de betreffende functie ook de aanroepende functie blokkeert kunnen side-effects zich d'r bij opdoen, omdat de zuiverheid van de data dan niet meer gegarandeerd is.

Daarom is de norm binnen Erlang ontwikkeling dan ook om een scheiding in een systeem te leggen op 'pure' en 'impure functions'.
_(Erlang, a purely functional programming lang… Wait, what?! | Medium, 20/11/2019)_

### First-class & Higher-order functions

Een 'first-class function' is niet meer dan het concept dat een functie als een variabele gebruikt kan worden.
_(First-class Function - Glossary | MDN, 2025)_

Een 'higher-order function' is een functie die één of meerderen functies als parameter accepteert en/of een functie retourneert. Dit concept bouwt voort op 'first-class functions'; zonder functies als variabelen kan men geen 'higher-order functions' maken.
_(Higher-order function - Wikipedia, 2026)_

Dit is een gegeven concept binnen Erlang doormiddel van 'funs' (_function objects_). Een fun is een waarde die verwijst naar een functie. Erlang ondersteunt hierbij zowel 'anonymous functions' als 'named functions'.
_(FUNS - Erlang System Documentation V28.3.1, z.d.)_

```Erlang
-module(math).
-export([square/1]).

square(X) -> X * X.
```

_Figuur 1: Voorbeeld van definitie van een first-class function 'square' in Erlang._

```Erlang
1> c(math).
{ok,math}
2> lists:map(fun math:square/1, [1, 2, 3]).
[1,4,9]
```

_Figuur 2: Voorbeeld van gebruik van een first-class function 'square' in een higher-order function call in de Erlang CLI._

### Immutability

Erlang is gebouwd op het fundamentele principe genaamd: "single assignment".
(_Expressions - Erlang System Documentation V28.3.1_, z.d.)

Volgens dit principe kan een variabele maar eenmalig een waarde toewijzen, dit is ook wel gekend als "initialization". Binnen Erlang is echter spraken van een enkele uitzondering op dit principe, het overschrijft de initiële waarde in het geval dat de overschrijvende waarde dezelfde waardes bevatten.
_(Pure function - Wikipedia, 2026)_

### Recursion

Erlang kent geen klassieke imperatieve loops zoals `for` of `while`. Vandaar is recursie de norm voor herhalende code. Een functie roept zichzelf aan totdat een 'base case' wordt bereikt, om oneindige aanroeping te voorkomen.

Een veelgebruikte vorm is lijstrecursie d.m.v. een `Head (H)` en `Tail (T)`, waarbij stapsgewijs door een lijst wordt gewerkt:

```Erlang
sum([]) -> 0;
sum([H | T]) -> H + sum(T).
```

_Figuur 3: Voorbeeld van lijstrecursie d.m.v. een Head & Tail in Erlang._

Dit bied een juiste implementatie van recursie, maar Erlang biedt ook meer performatieve opties wat betreft het geheugen gebruik.

Daarom heeft 'tail-recursie' in Erlang de voorkeur. Bij 'tail-recursie' is de recursieve aanroep de laatste operatie van de functie, waardoor de Erlang VM stack-hergebruik kan toepassen en de space complexity constant blijft:

```Erlang
sum(List) -> sum(List, 0).
sum([], Acc) -> Acc;
sum([H | T], Acc) -> sum(T, Acc + H);
```

_Figuur 4: Voorbeeld van tail-recursie d.m.v. een Head, Tail & Accumulator in Erlang._ _(Recursion | Learn You Some Erlang For Great Good!, z.d.)_

### Lazy evaluation

Het concept 'lazy evaluation' houdt in dat expressies pas worden geëvalueerd op het moment dat hun resultaat daadwerkelijk nodig is. Dit voorkomt onnodige berekeningen en kan efficiëntie verbeteren, vooral bij grote datasets.

Erlang is van nature 'strict/eager': expressies worden direct geëvalueerd. Wel kan lazy gedrag worden gemodelleerd door evaluatie expliciet uit te stellen, bijvoorbeeld door expressies te inkapselen in funs die pas bij aanroep worden uitgevoerd.
_(Erlang (programming language) - Wikipedia, 2026)_

### Pattern matching

Binnen Erlang wordt er gebruik gemaakt van pattern matching voor zowel validatie als het binden van ongebonden variabelen. Dit wordt gedaan op basis van 2 componenten, een 'pattern' en een 'term'.

De 'term' is een valide waarde na de evaluatie van de expressie. Dit zijn datatypes zoals integers, floats, lists, etc. Maar ook vallen dus de 'first-class functies' hieronder.

Het 'pattern' heeft dezelfde structuur als een 'term', maar geven de mogelijkheid om ongebonden variabelen aan waardes te binden.

## Challenge

De gekozen challenge is het implementeren van een eenvoudige chess engine. Een chess engine bestaat uit meerdere onderdelen die gezamenlijk bepalen welke zet in een gegeven positie het sterkst is. Het doel van deze opdracht is niet om een competitieve engine te bouwen, maar om een werkend systeem te ontwerpen waarin verschillende componenten van een schaakengine samenkomen binnen het functionele paradigma van Erlang.

Een chess engine bestaat uit meerdere opbouwende onderdelen. Allereerst moet de engine een representatie van het schaakbord en de stukken bevatten. Vanuit deze bordpositie moeten vervolgens alle legale zetten gegenereerd kunnen worden door middel van 'move generation'. Dit vereist onder andere logica voor het bepalen van mogelijke bewegingen van stukken en het controleren of een zet legaal is volgens de regels van het schaakspel.

Nadat mogelijke zetten zijn gegenereerd, kan de engine bepalen welke zet het meest gunstig is door middel van 'move evaluation'. Hierbij wordt voor iedere mogelijke zet een nieuwe bordpositie berekend, waarna een evaluatiefunctie bepaalt hoe sterk deze positie is. Traditioneel gebeurt dit sequentieel; zetten worden één voor één geanalyseerd.

Binnen deze challenge wordt echter gebruik gemaakt van een andere aanpak die goed aansluit bij de ontwerpfilosofie van Erlang. Iedere mogelijke zet wordt als een afzonderlijke 'branch' behandeld en kan gelijktijdig worden geëvalueerd door middel van afzonderlijke processen. Dit maakt gebruik van het feit dat Erlang lichtgewicht processen en message passing als primaire vorm van concurrency gebruikt.

De architectuur van het systeem bestaat daarom uit een supervisor die meerdere worker-processen aanstuurt. Nadat alle mogelijke zetten vanuit een positie zijn gegenereerd, start de supervisor voor iedere zet een worker. Deze worker berekent de resulterende bordpositie en voert daarop een evaluatiefunctie uit. Zodra de evaluatie is voltooid, stuurt het proces het resultaat terug naar een coördinerend proces dat het resultaat verzamelt.

Op basis van deze evaluaties kan vervolgens worden bepaald welke zetten het meest gunstig zijn. In plaats van het proces hier te stoppen, kan de engine ditzelfde evaluatieproces opnieuw toepassen op de resulterende bordposities. Hierdoor ontstaat een iteratief proces waarbij telkens een nieuwe laag van mogelijke zetten wordt onderzocht.

Elke geëvalueerde zet vormt daarmee een nieuwe 'branch' binnen een zoekboom van mogelijke spelverlopen. Vanuit de beste posities worden opnieuw mogelijke zetten gegenereerd en geëvalueerd, waardoor de engine meerdere stappen vooruit kan kijken in het spel. Dit proces wordt herhaald tot een vooraf bepaalde zoekdiepte is bereikt.

![[PositionDecisionTree.svg]]
_Figuur 1: Een versimpelde zoekboom, waarbij enkel de zetten van 2 pionnen zichtbaar worden gemaakt_.

Door deze structuur te combineren met Erlang processen kunnen verschillende vertakkingen van deze zoekboom gelijktijdig worden geanalyseerd. Iedere mogelijke zet kan door een afzonderlijk worker-proces worden onderzocht, terwijl een supervisor-proces toezicht houdt op het uitvoeren van deze evaluaties. Hierdoor kunnen meerdere mogelijke spelverlopen parallel worden onderzocht zonder dat processen onderling geheugen hoeven te delen.

De uitdaging van deze opdracht ligt daardoor in het combineren van meerdere concepten binnen één applicatie. Zo moet er een functionele representatie van een schaakbord worden ontworpen, moeten algoritmes voor zetgeneratie worden geïmplementeerd, en moet de evaluatie van zetten worden opgesplitst in gelijktijdig draaiende processen. Door deze onderdelen samen te brengen ontstaat een systeem waarin zowel functionele programmeerprincipes als Erlang-specifieke eigenschappen zoals concurrency en fault tolerance zichtbaar worden toegepast.

## Implementatie

Binnen dit hoofdstuk wordt toegelicht hoe de eerder besproken concepten concreet zijn toegepast binnen de implementatie van de chess engine.

Voor de representatie van het schaakbord zijn meerdere opties overwogen. Aanvankelijk was het plan om een tweedimensionale array (8×8) te gebruiken, omdat dit conceptueel dicht bij de visuele voorstelling van een schaakbord ligt. Tijdens het kijken van een YouTube-video van Sebastian Lague, waarin verschillende implementaties van chess engines werden vergeleken in een competitionele context, kwam echter een alternatieve representatie naar voren: een enkele lineaire array voor alle velden van het bord. Deze aanpak bleek niet alleen eenvoudiger te implementeren, maar maakt ook efficiënte berekeningen met index-offsets mogelijk.

In de uiteindelijke implementatie wordt het bord daarom opgebouwd als een tuple met één atom per veld, met indexes van 1 tot en met 64. Iedere index representeert een specifieke positie op het bord. Door gebruik te maken van index-aritmetiek kunnen richtingen eenvoudig worden berekend met offsets, bijvoorbeeld voor horizontale, verticale of diagonale bewegingen van stukken. Deze representatie vereenvoudigt onder andere de zetgeneratie en vormt daarmee de basis voor de rest van de engine.

```Erlang
{
	br, bn, bb, bk, bq, bb, bn, br,
	1   2   3   4   5   6   7   8

	bp, bp, bp, bp, bp, bp, bp, bp,
	9   10  11  12  13  14  15  16

	e,  e,  e,  e,  e,  e,  e,  e,
	17  18  19  20  21  22  23  24

	e,  e,  e,  e,  e,  e,  e,  e,
	25  26  27  28  29  30  31  32

	e,  e,  e,  e,  e,  e,  e,  e,
	33  34  35  36  37  38  39  40

	e,  e,  e,  e,  e,  e,  e,  e,
	41  42  43  44  45  46  47  48

	wp, wp, wp, wp, wp, wp, wp, wp,
	49  50  51  52  53  54  55  56

	wr, wn, wb, wq, wk, wb, wn, wr
	57  58  59  60  61  62  63  64
}.
```

_Figuur 2: Schaakbord representatie in vorm van een lineaire array waarbij de indexes zijn aangegeven._

### Implementatie van functionele concepten

Binnen de implementatie van de challenge komen de voorheen besproken functionele concepten in verschillende vormen terug.

#### Pure functions

De functies binnen de engine zijn opgezet als pure functions. Deze functies nemen invoerwaarden en retourneren een resultaat zonder bijwerkingen of afhankelijkheid van externe toestand.

Voorbeelden hiervan zijn de functies `board:new/0` en `board:move/3`:

```Erlang
% Geeft een de basispositie van een schaakbord terug als een tuple van 64 elementen.
% Elke index in de tuple vertegenwoordigt een veld op het bord, waarbij 1 overeenkomt met a8 en 64 overeenkomt met h1.
new() ->
    {
        br,bn,bb,bk,bq,bb,bn,br,
        bp,bp,bp,bp,bp,bp,bp,bp,
        e,e,e,e,e,e,e,e,
        e,e,e,e,e,e,e,e,
        e,e,e,e,e,e,e,e,
        e,e,e,e,e,e,e,e,
        wp,wp,wp,wp,wp,wp,wp,wp,
        wr,wn,wb,wq,wk,wb,wn,wr
    }.

% Verplaatst een stuk van FromIndex naar ToIndex op het bord en retourneert het nieuwe bord.
move(Board, FromIndex, ToIndex) ->
    Piece = element(FromIndex, Board),              
    % Haal het stuk op dat verplaatst moet worden
    Board1 = setelement(ToIndex, Board, Piece),    
    % Plaats het stuk op de nieuwe locatie
    setelement(FromIndex, Board1, e).              
    % Maak de oude locatie leeg en retourneer het nieuwe bord.
```

#### First-class & Higher-order functions

Het gebruik van higher-order functies en first-class functions maakte het mogelijk om generieke logica voor zetgeneratie te abstraheren. Bewegingspatronen van stukken konden als functies worden doorgegeven en gecombineerd, wat leidde tot een meer declaratieve beschrijving van spelregels.

Binnen de engine wordt dit onder andere toegepast bij het genereren van zetten. Functies zoals `lists:flatmap/2` worden gecombineerd met funs om verschillende bewegingspatronen van stukken te abstraheren. Dit is bijvoorbeeld zichtbaar in functies zoals `rook_moves/3`, `bishop_moves/3` en `knight_moves/3` binnen de module `move_gen`.

```Erlang
rook_moves(Board, Color, FromIndex) ->
    #{dirs := Dirs, range := Range} = pieces:rook(Color),      
    % Haal de bewegingsrichtingen en het bereik van de toren op uit de pieces-module.
    lists:flatmap(                                              
    % Gebruik flatmap om de resultaten van ray_moves voor elke richting te combineren tot één lijst van mogelijke zetten.
        fun(Dir) ->
            ray_moves(Board, Color, FromIndex, Dir, Range)
        end,
        Dirs
    ).
   
% De functies voor knight_moves en king_moves zijn anders omdat deze stukken zich op een unieke manier bewegen die niet eenvoudig kan worden afgehandeld door ray_moves.
knight_moves(Board, Color, FromIndex) ->
    #{dirs := Dirs} = pieces:knight(Color),                                      
    % Haal de bewegingsrichtingen van de knight op uit de pieces-module.
    lists:flatmap(                                                                
    % Gebruik flatmap om de resultaten van de mogelijke zetten voor elke richting te combineren tot één lijst van mogelijke zetten.
        fun(Dir) -> % Definieer een higher-order functie die wordt toegepast op elke richting in Dirs.
            ToIndex = FromIndex + Dir,
            case board_utils:is_valid_index(ToIndex)
              andalso board_utils:is_in_bounds(Dir, FromIndex, ToIndex) of
                false -> []; % Failed case: als de doelindex ongeldig is, retourneer een lege lijst.
                true ->      % Success case:
                  case element(ToIndex, Board) of
                    e ->
                        [ToIndex];   % Controleer of de doelindex leeg is
                    _Piece ->                                                      
                        case piece_utils:is_enemy(Board, ToIndex, Color) of
                        % Controleer of de doelindex een vijandelijk stuk bevat

                            true  -> [ToIndex];
                            % Retourneer de index als een geldige zet

                            false -> []
                            % Failed case: als de doelindex een vijand bevat, retourneer een lege lijst.
                        end
                end
            end
        end,
        Dirs
    ).
```

#### Immutability

Door bordposities als immutable structuren te behandelen, werd iedere zet een deterministische transformatie van een bestaande toestand naar een nieuwe. Dit sluit goed aan bij het functionele paradigma, waarin state niet wordt gemuteerd maar vervangen. Hierbij was het idee, eenvoudiger parallelle evaluatie van zetten te realiseren, omdat processen geen gedeelde mutable state nodig hebben.

Wanneer een zet wordt uitgevoerd via `board:move/3`, wordt er geen bestaand bord gemuteerd. In plaats daarvan wordt een nieuwe tuple gecreëerd waarin de gewijzigde velden zijn toegepast. Intern gebeurt dit met behulp van `setelement`, waarbij een nieuwe bordstructuur ontstaat.

```Erlang
% Verplaatst een stuk van FromIndex naar ToIndex op het bord en retourneert het nieuwe bord.
move(Board, FromIndex, ToIndex) ->
    Piece = element(FromIndex, Board),              
    % Haal het stuk op dat verplaatst moet worden
    Board1 = setelement(ToIndex, Board, Piece),    
    % Plaats het stuk op de nieuwe locatie
    setelement(FromIndex, Board1, e).              
    % Maak de oude locatie leeg en retourneer het nieuwe bord.
```

#### Recursion

Recursie speelde een centrale rol in het iteratief doorlopen van mogelijke zetten. Door gebruik te maken van tail-recursie kon dit efficiënt worden uitgevoerd zonder onnodig stackgebruik.

Binnen de zetgeneratie wordt dit bijvoorbeeld toegepast in de functie `ray_moves/7`. Deze functie verwerkt bewegingen van stukken die zich in een lijn kunnen verplaatsen, zoals torens, lopers en koningingen. De functie doorloopt een richting stap voor stap totdat een grens of blokkade wordt bereikt.

```Erlang
% Deze tail-recursieve functie genereert zetten in een bepaalde richting (Dir) voor stukken die zich over meerdere velden kunnen bewegen (zoals torens, lopers en koningen).
ray_moves(Board, Color, FromIndex, Dir, Range) ->
    ray_moves(Board, Color, FromIndex, Dir, Range, 1, []).

% Base case: als de stap groter is dan het bereik van het stuk, retourneer de geaccumuleerde zetten.
ray_moves(_, _, _, _, Range, Step, Acc)
  when Step > Range ->
    lists:reverse(Acc);

% Recursive case: bereken de volgende index in de richting van de beweging en controleer of deze geldig is.
ray_moves(Board, Color, FromIndex, Dir, Range, Step, Acc) ->
    Index = FromIndex + Dir * Step,
    case board_utils:is_valid_index(Index)
      andalso board_utils:is_in_bounds(Dir, FromIndex, Index) of
        false ->
            lists:reverse(Acc);
        true ->
            case element(Index, Board) of
                e ->
                    ray_moves(Board, Color, FromIndex, Dir, Range, Step + 1, [Index | Acc]);
                    % Als het veld leeg is, ga verder in dezelfde richting en voeg de index toe aan de lijst van mogelijke zetten.
                _Piece ->
                    case piece_utils:is_enemy(Board, Index, Color) of
                        true  -> lists:reverse([Index | Acc]);
                        false -> lists:reverse(Acc)
                    end
            end
    end.
```

#### Lazy evaluation

Zoals in het onderzoek benoemd; Erlang evalueert expressies standaard direct (eager evaluation). Toch kan gedrag dat lijkt op lazy evaluation worden gemodelleerd door berekeningen te verpakken in funs.

Binnen deze implementatie gebeurt dit onder andere bij het gebruik van funs in combinatie met `lists:flatmap`. Door logica in een fun te plaatsen wordt de daadwerkelijke evaluatie uitgesteld totdat de functie daadwerkelijk wordt aangeroepen. Dit maakt het mogelijk om berekeningen lokaal te organiseren en biedt tevens een natuurlijke scheiding wanneer bepaalde onderdelen later parallel uitgevoerd worden.

```Erlang
% De functies voor knight_moves en king_moves zijn anders omdat deze stukken zich op een unieke manier bewegen die niet eenvoudig kan worden afgehandeld door ray_moves.
knight_moves(Board, Color, FromIndex) ->
    #{dirs := Dirs} = pieces:knight(Color),                                      
    % Haal de bewegingsrichtingen van de knight op uit de pieces-module.
    lists:flatmap(                                                                
    % Gebruik flatmap om de resultaten van de mogelijke zetten voor elke richting te combineren tot één lijst van mogelijke zetten.
        fun(Dir) -> % Definieer een higher-order functie die wordt toegepast op elke richting in Dirs.
            ToIndex = FromIndex + Dir,
            case board_utils:is_valid_index(ToIndex)
              andalso board_utils:is_in_bounds(Dir, FromIndex, ToIndex) of
                false -> []; % Failed case: als de doelindex ongeldig is, retourneer een lege lijst.
                true ->      % Success case:
                  case element(ToIndex, Board) of
                    e ->
                        [ToIndex];   % Controleer of de doelindex leeg is
                    _Piece ->                                                      
                        case piece_utils:is_enemy(Board, ToIndex, Color) of
                        % Controleer of de doelindex een vijandelijk stuk bevat

                            true  -> [ToIndex];
                            % Retourneer de index als een geldige zet

                            false -> []
                            % Failed case: als de doelindex een vijand bevat, retourneer een lege lijst.
                        end
                end
            end
        end,
        Dirs
    ).
```

#### Pattern matching

Pattern matching bleek een krachtig middel om logica direct in functiehoofden te modelleren. In plaats van conditionele structuren te gebruiken, kon gedrag afhankelijk van bijvoorbeeld stuktype of kleur direct worden uitgesplitst in afzonderlijke functievarianten. Dit verhoogde de leesbaarheid.

Pattern matching vormt een centraal onderdeel van de implementatie en wordt gebruikt voor zowel validatie als destructuring van data.

Zo worden in `pieces.erl` verschillende varianten van stukken onderscheiden via functiehoofden, zoals bijvoorbeeld `pawn(white)` en `pawn(black)`. Hierdoor kan gedrag afhankelijk van de kleur van een stuk direct in het functiepatroon worden verwerkt.

```Erlang
% De functies nemen de kleur van het stuk als argument voor pattern matching en retourneren een map met de relevante informatie.
pawn(white) ->
    #{
        name => wp,
        dirs => -8
    };

pawn(black) ->
    #{
        name => bp,
        dirs => 8
    }.
```

Daarnaast wordt pattern matching gebruikt bij het ontleden van stukinformatie, bijvoorbeeld in expressies zoals `{Type, Color} = piece_utils:get_piece_info(Piece)`.

```Erlang
% Deze functie genereert alle mogelijke (niet aanvallende) zetten voor een stuk op een gegeven index.
generate(Board, FromIndex) ->
    case element(FromIndex, Board) of
        e ->
            [];
        Piece ->
            {Type, Color} = piece_utils:get_piece_info(Piece),
            generate_moves(Type, Board, Color, FromIndex)
    end.

% Hieronder worden specifieke functies gedefinieerd voor het genereren van zetten voor elk type stuk.
% Deze functies maken gebruik van pattern matching om het type van het stuk te bepalen en roepen vervolgens de juiste vervolg-functies aan om de mogelijke zetten te berekenen.
generate_moves(pawn, Board, Color, FromIndex)   -> pawn_moves(Board, Color, FromIndex);
generate_moves(rook, Board, Color, FromIndex)   -> rook_moves(Board, Color, FromIndex);
generate_moves(bishop, Board, Color, FromIndex) -> bishop_moves(Board, Color, FromIndex);
generate_moves(knight, Board, Color, FromIndex) -> knight_moves(Board, Color, FromIndex);
generate_moves(queen, Board, Color, FromIndex)  -> queen_moves(Board, Color, FromIndex);
generate_moves(king, Board, Color, FromIndex)   -> king_moves(Board, Color, FromIndex).
```

## Testplan

De testen binnen dit testplan zijn handmatig uitgevoerd. Voor elke functie is het verwachte gedrag gecontroleerd door concrete aanroepen te doen in de Erlang-shell en de resultaten te vergelijken met de beoogde uitkomsten. Hierbij is gefocust op functionele correctheid en het verifiëren van de belangrijkste logische paden binnen de implementatie.

### Board Module

| Function | Assert                  | Act                                   | Assert                                                                                                               |
| -------- | ----------------------- | ------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `new/0`  | -                       | `Board1 = board:new().`               | `Board1 = {br,bn,bb,bk,bq,bb,bn,br,bp,bp,bp,bp,bp,bp,bp,bp,e,e,e,e,e,e,e,e,e,e,e,e,e,...}`                           |
| `move/3` | `Board1 = board:new().` | `Board2 = board:move(Board1, 1, 36).` | `element(36, Board2)` bevat het atom `br` voor 'Black Rook' en `element(1, Board2)` bevat het atom `e` voor 'Empty'. |

### Board Utils

| Function           | Assert | Act                                              | Assert                             |
| ------------------ | ------ | ------------------------------------------------ | ---------------------------------- |
| `is_valid_index/1` | -      | `Boolean = board_utils:is_valid_index(36).`      | `Boolean` bevat de waarde `True`.  |
| `is_valid_index/1` | -      | `Boolean = board_utils:is_valid_index(65).`      | `Boolean` bevat de waarde `False`. |
| `is_in_bounds/3`   | -      | `Boolean = board_utils:is_in_bounds(1, 36, 37).` | `Boolean` bevat de waarde `True`.  |
| `is_in_bounds/3`   | -      | `Boolean = board_utils:is_in_bounds(1, 8, 9).`   | `Boolean` bevat de waarde `False`. |

### Move Generation

| Function     | Assert                                                 | Act                                 | Assert                                                  |
| ------------ | ------------------------------------------------------ | ----------------------------------- | ------------------------------------------------------- |
| `generate/2` | `B = board:new().`<br><br>`B2 = board:move(B, 1, 36).` | `Moves = move_gen:generate(B, 36).` | `Moves` bevat de waardes `[37,38,39,40,35,34,33,44,28]` |

## Reflectie

Tijdens het werken met functionele concepten werd echter ook duidelijk dat bepaalde constructies zowel voordelen als nadelen hebben. Het functionele paradigma is sterk toepasbaar op wiskundige problematiek. De manier waarop bordtoestanden worden gemodelleerd als pure functies lijkt sterk op het transformeren van wiskundige functies. Deze denkwijze introduceert echter een extra abstractielaag. Waar objectgeoriënteerde structuren vaak duidelijke domeinconcepten bieden via classes en benoemde verantwoordelijkheden, vereist functionele modellering een meer indirecte manier van structureren. Hierdoor kan het moeilijker worden om complexe systemen intuïtief te organiseren.

Een concreet knelpunt dat werd ervaren is het ontbreken van een centrale plek voor gedeelde eigenschappen of context. In een objectgeoriënteerde aanpak zouden dergelijke eigenschappen vaak als velden binnen een object worden beheerd. Binnen het functionele paradigma moet deze informatie expliciet worden doorgegeven tussen functies. Dit leidt snel tot wat ervaren kan worden als ‘property propagation’, waarbij steeds meer parameters nodig zijn om context te behouden. Dit kan de leesbaarheid en onderhoudbaarheid negatief beïnvloeden, vooral in grotere systemen.

Ten opzichte van imperatieve talen biedt het functionele paradigma duidelijke voordelen op het gebied van voorspelbaarheid, testbaarheid en paralleliseerbaarheid. Doordat (pure) functies geen bijwerkingen hebben, kan gedrag eenvoudiger worden geanalyseerd en gevalideerd. Dit sluit goed aan bij de architectuur van Erlang, waarin concurrency en fault tolerance centraal staan. Tegelijkertijd verliest men deels het gebruiksgemak van concepten zoals 'encapsulatie' en 'separation of concerns' zoals die in objectgeoriënteerde talen gangbaar zijn.

## Conclusie

Deze opdracht heeft laten zien dat het functionele paradigma goed aansluit bij het modelleren van deterministische systeemtransformaties, zoals het representeren en manipuleren van bordtoestanden binnen een chess engine. Door gebruik te maken van principes zoals immutability, pure functies en recursie kon een consistente en voorspelbare implementatie worden gerealiseerd.

Tegelijkertijd werd duidelijk dat het ontwerpen van een groter systeem in een functionele stijl een andere manier van structureren vereist dan meer gangbare imperatieve of objectgeoriënteerde benaderingen. Het expliciet doorgeven van toestand en context tussen functies kan leiden tot een hogere mate van abstractie en complexiteit in de code-organisatie in de vorm van 'property propagation'. Desondanks biedt het paradigma duidelijke voordelen op het gebied van testbaarheid, redeneerbaarheid en paralleliseerbaarheid, wat goed aansluit bij de ontwerpfilosofie van Erlang.

## Bronnenlijst

1. _Opdracht Functioneel paradigma | Algoritmes, paradigma’s en programmeertalen_. (z.d.). https://aim-cni.github.io/app/docs/Paradigma%20challenge/opdracht_functioneel_programmeren
2. _Erlang, a purely functional programming lang… Wait, what?! | Medium_ (2019, 20 november). https://erszcz.medium.com/erlang-a-purely-functional-programming-lang-wait-what-5f27fcac55be
3. _Pure function_. Wikipedia. (2025, 24 september). https://en.wikipedia.org/wiki/Pure_function
4. _First-class function - Glossary | MDN_. (2025, 18 juli). https://developer.mozilla.org/en-US/docs/Glossary/First-class_Function
5. _Higher-order function_. Wikipedia. (2026, 16 januari). https://en.wikipedia.org/wiki/Higher-order_function
6. _FUNS - Erlang System Documentation V28.3.1_. (z.d.). https://www.erlang.org/doc/system/funs.html
7. _Expressions - Erlang System Documentation V28.3.1_. (z.d.). https://www.erlang.org/doc/system/expressions.html
8. _Assignment (computer science)_. Wikipedia. (2026, januari 22). https://en.wikipedia.org/wiki/Assignment_(computer_science)#Single_assignment
9. _Recursion | Learn You Some Erlang for Great Good!_ (z.d.). https://learnyousomeerlang.com/recursion
10. _Erlang (programming language)_. Wikipedia. (2026, februari 9). https://en.wikipedia.org/wiki/Erlang_(programming_language)
11. _Pattern Matching - Erlang System Documentation V28.3.1_. (z.d.). https://www.erlang.org/doc/system/patterns.html
