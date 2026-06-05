-module(pieces).
-export([pawn/1, rook/1, knight/1, bishop/1, king/1, queen/1, value/1]).

% Deze module definieert de eigenschappen van elk schaakstuk, zoals hun naam, bewegingsrichtingen en bereik.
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

rook(white) ->
    #{ 
        name => wr,
        dirs => [1,-1,8,-8], 
        range => 7
    };

rook(black) ->
    #{ 
        name => br,
        dirs => [1,-1,8,-8], 
        range => 7
    }.

knight(white) ->
    #{ 
        name => wn, 
        dirs => [-17, -15, -10, -6, 6, 10, 15, 17] 
    };

knight(black) ->
    #{ 
        name => bn,
        dirs => [-17, -15, -10, -6, 6, 10, 15, 17] 
    }.

bishop(white) -> 
    #{ 
        name => wb,
        dirs => [-9,-7,7,9], 
        range => 7
    };

bishop(black) -> 
    #{ 
        name => bb,
        dirs => [-9,-7,7,9], 
        range => 7
    }.

king(white) ->
    #{ 
        name => wk,
        dirs => [-9,-8,-7,-1,1,7,8,9], 
        range => 1
    };

king(black) ->
    #{ 
        name => bk,
        dirs => [-9,-8,-7,-1,1,7,8,9], 
        range => 1
    }.

queen(white) ->
    #{ 
        name => wq,
        dirs => [-9,-8,-7,-1,1,7,8,9], 
        range => 7
    };

queen(black) ->
    #{
        name => bq,
        dirs => [-9,-8,-7,-1,1,7,8,9],
        range => 7
    }.

% Retourneert de materiaalwaarde van een stuktype in centipunten.
value(pawn)   -> 100;
value(knight) -> 320;
value(bishop) -> 330;
value(rook)   -> 500;
value(queen)  -> 900;
value(king)   -> 20000.



    