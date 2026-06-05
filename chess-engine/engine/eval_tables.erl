-module(eval_tables).
-export([pst/2]).

% Geeft de positiewaarde-tabel (PST) terug voor een gegeven stuktype en kleur.
% Elke tabel is een tuple van 64 waarden, geïndexeerd 1..64 overeenkomend met de bordindeling
% (index 1 = a8, index 64 = h1). Positieve waarden = gunstige positie voor dat stuk.
% De zwarte tabellen zijn de rij-gespiegelde versie van de witte tabellen.
pst(pawn, white) ->
    {
          0,   0,   0,   0,   0,   0,   0,   0,  %% rank 8 – promotie, kan niet als pion
         50,  50,  50,  50,  50,  50,  50,  50,  %% rank 7 – bijna promotie
         10,  10,  20,  30,  30,  20,  10,  10,  %% rank 6
          5,   5,  10,  25,  25,  10,   5,   5,  %% rank 5
          0,   0,   0,  20,  20,   0,   0,   0,  %% rank 4
          5,  -5, -10,   0,   0, -10,  -5,   5,  %% rank 3
          5,  10,  10, -20, -20,  10,  10,   5,  %% rank 2 – startpositie
          0,   0,   0,   0,   0,   0,   0,   0   %% rank 1 – kan niet als pion
    };
pst(pawn, black) ->
    {
          0,   0,   0,   0,   0,   0,   0,   0,  %% rank 8 – kan niet als pion
          5,  10,  10, -20, -20,  10,  10,   5,  %% rank 7 – startpositie
          5,  -5, -10,   0,   0, -10,  -5,   5,  %% rank 6
          0,   0,   0,  20,  20,   0,   0,   0,  %% rank 5
          5,   5,  10,  25,  25,  10,   5,   5,  %% rank 4
         10,  10,  20,  30,  30,  20,  10,  10,  %% rank 3
         50,  50,  50,  50,  50,  50,  50,  50,  %% rank 2 – bijna promotie
          0,   0,   0,   0,   0,   0,   0,   0   %% rank 1 – promotie, kan niet als pion
    };

% Paard: symmetrisch – centrumvelden zijn voor beide kleuren het beste.
pst(knight, _Color) ->
    {
        -50, -40, -30, -30, -30, -30, -40, -50,  %% rank 8
        -40, -20,   0,   0,   0,   0, -20, -40,  %% rank 7
        -30,   0,  10,  15,  15,  10,   0, -30,  %% rank 6
        -30,   5,  15,  20,  20,  15,   5, -30,  %% rank 5
        -30,   0,  15,  20,  20,  15,   0, -30,  %% rank 4
        -30,   5,  10,  15,  15,  10,   5, -30,  %% rank 3
        -40, -20,   0,   5,   5,   0, -20, -40,  %% rank 2
        -50, -40, -30, -30, -30, -30, -40, -50   %% rank 1
    };

% Loper: symmetrisch – lange diagonalen zijn voor beide kleuren het beste.
pst(bishop, _Color) ->
    {
        -20, -10, -10, -10, -10, -10, -10, -20,  %% rank 8
        -10,   0,   0,   0,   0,   0,   0, -10,  %% rank 7
        -10,   0,   5,  10,  10,   5,   0, -10,  %% rank 6
        -10,   5,   5,  10,  10,   5,   5, -10,  %% rank 5
        -10,   0,  10,  10,  10,  10,   0, -10,  %% rank 4
        -10,  10,  10,  10,  10,  10,  10, -10,  %% rank 3
        -10,   5,   0,   0,   0,   0,   5, -10,  %% rank 2
        -20, -10, -10, -10, -10, -10, -10, -20   %% rank 1
    };

% Toren: bonus voor de 7e rij (aanval op pionnen) en open lijnen.
pst(rook, white) ->
    {
          0,   0,   0,   0,   0,   0,   0,   0,  %% rank 8
          5,  10,  10,  10,  10,  10,  10,   5,  %% rank 7 – ideale aanvalsrij voor wit
         -5,   0,   0,   0,   0,   0,   0,  -5,  %% rank 6
         -5,   0,   0,   0,   0,   0,   0,  -5,  %% rank 5
         -5,   0,   0,   0,   0,   0,   0,  -5,  %% rank 4
         -5,   0,   0,   0,   0,   0,   0,  -5,  %% rank 3
         -5,   0,   0,   0,   0,   0,   0,  -5,  %% rank 2
          0,   0,   0,   5,   5,   0,   0,   0   %% rank 1 – bonus d1/e1 (open lijn)
    };
pst(rook, black) ->
    {
          0,   0,   0,   5,   5,   0,   0,   0,  %% rank 8 – bonus d8/e8 (open lijn)
         -5,   0,   0,   0,   0,   0,   0,  -5,  %% rank 7
         -5,   0,   0,   0,   0,   0,   0,  -5,  %% rank 6
         -5,   0,   0,   0,   0,   0,   0,  -5,  %% rank 5
         -5,   0,   0,   0,   0,   0,   0,  -5,  %% rank 4
         -5,   0,   0,   0,   0,   0,   0,  -5,  %% rank 3
          5,  10,  10,  10,  10,  10,  10,   5,  %% rank 2 – ideale aanvalsrij voor zwart
          0,   0,   0,   0,   0,   0,   0,   0   %% rank 1
    };

% Dame: symmetrisch – lichte voorkeur voor centrum, niet te vroeg ontwikkelen.
pst(queen, _Color) ->
    {
        -20, -10, -10,  -5,  -5, -10, -10, -20,  %% rank 8
        -10,   0,   0,   0,   0,   0,   0, -10,  %% rank 7
        -10,   0,   5,   5,   5,   5,   0, -10,  %% rank 6
         -5,   0,   5,   5,   5,   5,   0,  -5,  %% rank 5
          0,   0,   5,   5,   5,   5,   0,  -5,  %% rank 4
        -10,   5,   5,   5,   5,   5,   0, -10,  %% rank 3
        -10,   0,   5,   0,   0,   0,   0, -10,  %% rank 2
        -20, -10, -10,  -5,  -5, -10, -10, -20   %% rank 1
    };

% Koning: bonus voor rochade-positie (hoek), straf voor het centrum (middenspel).
pst(king, white) ->
    {
        -30, -40, -40, -50, -50, -40, -40, -30,  %% rank 8 – gevaarlijk voor witte koning
        -30, -40, -40, -50, -50, -40, -40, -30,  %% rank 7
        -30, -40, -40, -50, -50, -40, -40, -30,  %% rank 6
        -30, -40, -40, -50, -50, -40, -40, -30,  %% rank 5
        -20, -30, -30, -40, -40, -30, -30, -20,  %% rank 4
        -10, -20, -20, -20, -20, -20, -20, -10,  %% rank 3
         20,  20,   0,   0,   0,   0,  20,  20,  %% rank 2
         20,  30,  10,   0,   0,  10,  30,  20   %% rank 1 – b1/g1 = gerocheeerd (best)
    };
pst(king, black) ->
    {
         20,  30,  10,   0,   0,  10,  30,  20,  %% rank 8 – b8/g8 = gerocheeerd (best)
         20,  20,   0,   0,   0,   0,  20,  20,  %% rank 7
        -10, -20, -20, -20, -20, -20, -20, -10,  %% rank 6
        -20, -30, -30, -40, -40, -30, -30, -20,  %% rank 5
        -30, -40, -40, -50, -50, -40, -40, -30,  %% rank 4
        -30, -40, -40, -50, -50, -40, -40, -30,  %% rank 3
        -30, -40, -40, -50, -50, -40, -40, -30,  %% rank 2
        -30, -40, -40, -50, -50, -40, -40, -30   %% rank 1 – gevaarlijk voor zwarte koning
    }.
