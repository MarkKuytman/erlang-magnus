-module(attack_gen).
-export([generate/2, generate_targeting/3]).

generate(Board, SideColor) ->
    OpponentColor = piece_utils:opponent(SideColor),
    lists:usort(lists:flatmap(
        fun(Index) ->
            case element(Index, Board) of
                e -> [];
                Piece ->
                    generate_targeting(Board, Index, OpponentColor)
            end
        end,
        lists:seq(1, tuple_size(Board))
    )).

generate_targeting(Board, FromIndex, DefenderColor) ->
    lists:usort(lists:flatmap(
        fun(Index) ->
            case element(Index, Board) of
                e -> [];
                Piece ->
                    {Type, PieceColor} = piece_utils:get_piece_info(Piece),
                    case PieceColor =:= DefenderColor of
                        false -> [];
                        true  -> attack_squares(Type, Board, DefenderColor, Index)
                    end
            end
        end,
        lists:seq(1, tuple_size(Board))
    )).

attack_squares(pawn, Board, Color, FromIndex)   -> pawn_attack_squares(Color, FromIndex);
attack_squares(rook, Board, Color, FromIndex)   -> move_gen:rook_moves(Board, Color, FromIndex);
attack_squares(bishop, Board, Color, FromIndex) -> move_gen:bishop_moves(Board, Color, FromIndex);
attack_squares(knight, Board, Color, FromIndex) -> move_gen:knight_moves(Board, Color, FromIndex);
attack_squares(queen, Board, Color, FromIndex)  -> move_gen:queen_moves(Board, Color, FromIndex);
attack_squares(king, Board, Color, FromIndex)   -> king_attack_squares(Board, Color, FromIndex).

pawn_attack_squares(Color, FromIndex) ->
    #{dirs := Dir} = pieces:pawn(Color),
    OneStepIndex = FromIndex + Dir,
    Captures = [OneStepIndex - 1, OneStepIndex + 1],
    [Index || Index <- Captures, board_utils:is_valid_index(Index)].

king_attack_squares(Board, Color, FromIndex) ->
    #{dirs := Dirs} = pieces:king(Color),
    lists:flatmap(
        fun(Dir) ->
            ToIndex = FromIndex + Dir,
            case board_utils:is_valid_index(ToIndex)
              andalso board_utils:is_in_bounds(Dir, FromIndex, ToIndex) of
                false -> [];
                true  ->
                    case element(ToIndex, Board) of
                        e -> [ToIndex];
                        _Piece ->
                            case piece_utils:is_enemy(Board, ToIndex, Color) of
                                true  -> [ToIndex];
                                false -> []
                            end
                    end
            end
        end,
        Dirs
    ).