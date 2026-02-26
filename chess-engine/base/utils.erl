-module(utils).
-export([is_enemy/3]).

is_enemy(Board, Index, Color) ->
    case element(Index, Board) of
        e -> false;
        Piece -> piece_color(Piece) =/= Color
    end.