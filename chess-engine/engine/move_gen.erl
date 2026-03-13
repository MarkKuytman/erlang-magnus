-module(move_gen).
-export([generate/2, rook_moves/3, bishop_moves/3, knight_moves/3, queen_moves/3]).

generate(Board, FromIndex) ->
    case element(FromIndex, Board) of
        e ->
            [];
        Piece ->
            {Type, Color} = piece_utils:get_piece_info(Piece),
            generate_moves(Type, Board, Color, FromIndex)
    end.

generate_moves(pawn, Board, Color, FromIndex)   -> pawn_moves(Board, Color, FromIndex);
generate_moves(rook, Board, Color, FromIndex)   -> rook_moves(Board, Color, FromIndex);
generate_moves(bishop, Board, Color, FromIndex) -> bishop_moves(Board, Color, FromIndex);
generate_moves(knight, Board, Color, FromIndex) -> knight_moves(Board, Color, FromIndex);
generate_moves(queen, Board, Color, FromIndex)  -> queen_moves(Board, Color, FromIndex);
generate_moves(king, Board, Color, FromIndex)   -> king_moves(Board, Color, FromIndex).


ray_moves(Board, Color, FromIndex, Dir, Range) ->
    ray_moves(Board, Color, FromIndex, Dir, Range, 1, []).

ray_moves(_, _, _, _, Range, Step, Acc)
  when Step > Range ->
    lists:reverse(Acc);

ray_moves(Board, Color, FromIndex, Dir, Range, Step, Acc) ->
    Index = FromIndex + Dir * Step,
    case board_utils:is_valid_index(Index) 
      andalso board_utils:is_in_bounds(Dir, FromIndex, Index) of
        false ->
            lists:reverse(Acc);
        true ->
            case element(Index, Board) of
                e ->
                    ray_moves(Board, Color, FromIndex, Dir, Range, Step + 1, [Index | Acc]);
                _Piece ->
                    case piece_utils:is_enemy(Board, Index, Color) of
                        true  -> lists:reverse([Index | Acc]);
                        false -> lists:reverse(Acc)
                    end
            end
    end.

rook_moves(Board, Color, FromIndex) ->
    #{dirs := Dirs, range := Range} = pieces:rook(Color),
    lists:flatmap(
        fun(Dir) ->
            ray_moves(Board, Color, FromIndex, Dir, Range)
        end,
        Dirs
    ).

bishop_moves(Board, Color, FromIndex) ->
    #{dirs := Dirs, range := Range} = pieces:bishop(Color),
    lists:flatmap(
        fun(Dir) ->
            ray_moves(Board, Color, FromIndex, Dir, Range)
        end,
        Dirs
    ).

queen_moves(Board, Color, FromIndex) ->
    #{dirs := Dirs, range := Range} = pieces:queen(Color),
    lists:flatmap(
        fun(Dir) ->
            ray_moves(Board, Color, FromIndex, Dir, Range)
        end,
        Dirs
    ).


knight_moves(Board, Color, FromIndex) ->
    #{dirs := Dirs} = pieces:knight(Color),
    lists:flatmap(
        fun(Dir) ->
            ToIndex = FromIndex + Dir,
            case board_utils:is_valid_index(ToIndex) 
              andalso board_utils:is_in_bounds(Dir, FromIndex, ToIndex) of
                false -> 
                    [];
                true -> 
                  case element(ToIndex, Board) of
                    e ->
                        [ToIndex];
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

king_moves(Board, Color, FromIndex) ->
    #{dirs := Dirs} = pieces:king(Color),
        lists:flatmap(
        fun(Dir) ->
            ToIndex = FromIndex + Dir,
            case board_utils:is_valid_index(ToIndex) 
              andalso board_utils:is_in_bounds(Dir, FromIndex, ToIndex)
                andalso not board_utils:is_under_attack(Board, Color, ToIndex) of
                    false -> 
                        [];
                    true -> 
                    case element(ToIndex, Board) of
                        e ->
                            [ToIndex];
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


pawn_moves(Board, Color, FromIndex) ->
    #{dirs := Dirs} = pieces:pawn(Color),
    OneStepIndex = FromIndex + Dirs,
    TwoStepIndex = FromIndex + Dirs * 2,
    Captures = [OneStepIndex - 1, OneStepIndex + 1],    %% TODO: Add 'En Passant' 


    OneStepMoves = case element(OneStepIndex, Board) of
            e -> [OneStepIndex];
            _ -> []
        end,

    TwoStepMoves = case {FromIndex, Color} of
            {Index, black} when Index >= 9 andalso Index =< 16 ->
                case element(TwoStepIndex, Board) of
                    e -> OneStepMoves ++ [TwoStepIndex];
                    _ -> OneStepMoves
                end;
            {Index, white} when Index >= 49 andalso Index =< 56 ->
                case element(TwoStepIndex, Board) of
                    e -> OneStepMoves ++ [TwoStepIndex];
                    _ -> OneStepMoves
                end;
            _ -> OneStepMoves
        end,

    CaptureMoves = [Index || Index <- Captures, piece_utils:is_enemy(Board, Index, Color)],

    TwoStepMoves ++ CaptureMoves.
