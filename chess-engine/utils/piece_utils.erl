-module(piece_utils).
-export([is_enemy/3, get_piece_info/1, opponent/1]).

get_piece_info(Piece) ->
    Color =
        case Piece of
            wp -> white; wn -> white; wb -> white;
            wr -> white; wq -> white; wk -> white;
            bp -> black; bn -> black; bb -> black;
            br -> black; bq -> black; bk -> black
        end,
    Type =
        case Piece of
            wp -> pawn; bp -> pawn;
            wn -> knight; bn -> knight;
            wb -> bishop; bb -> bishop;
            wr -> rook;   br -> rook;
            wq -> queen;  bq -> queen;
            wk -> king;   bk -> king
        end,
    {Type, Color}.

is_enemy(Board, Index, Color) ->
    case element(Index, Board) of
        e -> false;
        PieceName -> 
            {_Type, PieceColor} = get_piece_info(PieceName),
            PieceColor =/= Color
    end.

opponent(white) -> black;
opponent(black) -> white.