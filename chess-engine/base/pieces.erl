-module(pieces).
-export([pawn/1]).
-export([rook/1]).
-export([knight/1]).
-export([bishop/1]).
-export([king/1]).
-export([queen/1]).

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



    