-module(board).
-export([new/0]).
-export([move/3]).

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

move(Board, FromIndex, ToIndex) ->
    Piece = element(FromIndex, Board),
    Board1 = setelement(ToIndex, Board, Piece),
    setelement(FromIndex, Board1, e).


