-module(utils).
-export([is_enemy/3, is_valid_index/1, is_dir_ok/3, get_piece_info/1]).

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

is_valid_index(Index) ->
    Index >= 1 andalso Index =< 64.

is_same_rank(From, To) ->
    (From - 1) div 8 =:= (To - 1) div 8.

is_same_file(From, To) ->
    (From - 1) rem 8 =:= (To - 1) rem 8.

is_dir_ok(Dir, From, To) ->
    FileFrom = (From - 1) rem 8,
    FileTo   = (To - 1) rem 8,
    RankFrom = (From - 1) div 8,
    RankTo   = (To - 1) div 8,

    case Dir of
        1  -> FileTo > FileFrom, RankTo =:= RankFrom;       % Right
       -1  -> FileTo < FileFrom, RankTo =:= RankFrom;       % Left
        8  -> FileTo =:= FileFrom, RankTo > RankFrom;       % Down
       -8  -> FileTo =:= FileFrom, RankTo < RankFrom;       % Up
        7  -> FileTo < FileFrom, RankTo > RankFrom;         % Down & Lef
        9  -> FileTo > FileFrom, RankTo > RankFrom;         % Down & Right
       -7  -> FileTo > FileFrom, RankTo < RankFrom;         % Up & Right
       -9  -> FileTo < FileFrom, RankTo < RankFrom;         % Up & Left
        _  -> false                                         % Default on wildcard
    end.

abs_file_delta(A, B) ->
    abs(((A - 1) rem 8) - ((B - 1) rem 8)).