-module(board).
-export([new/0]).

new() -> 
    {
        {br,bn,bb,bk,bq,bb,bn,br},
        {bp,bp,bp,bp,bp,bp,bp,bp},
        {e,e,e,e,e,e,e,e},
        {e,e,e,e,e,e,e,e},
        {e,e,e,e,e,e,e,e},
        {e,e,e,e,e,e,e,e},
        {wp,wp,wp,wp,wp,wp,wp,wp},
        {wr,wn,wb,wq,wk,wb,wn,wr}
    }.

move(Board, {FromRow, FromCol}, {ToRow, ToCol}) ->
    Piece = lists:nth(FromCol, lists:nth(FromRow, Board)),
    Board1 = update_board(Board, {ToRow, ToCol}, Piece),
    update_board(Board1, {FromRow, FromCol}, e).