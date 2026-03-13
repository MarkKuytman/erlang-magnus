-module(board).
-export([new/0]).
-export([move/3]).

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
    Piece = element(FromIndex, Board),              % Haal het stuk op dat verplaatst moet worden
    Board1 = setelement(ToIndex, Board, Piece),     % Plaats het stuk op de nieuwe locatie
    setelement(FromIndex, Board1, e).               % Maak de oude locatie leeg en retourneer het nieuwe bord.


