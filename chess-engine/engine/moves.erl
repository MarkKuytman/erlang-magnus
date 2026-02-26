-module(moves).
-export([pawn_moves/3]).

get_moves(Board, FromIndex) ->
    case element(FromIndex, Board) of
        e ->
            [];
        Piece ->
            {Type, Color} = utils:piece_info(Piece),
            piece_moves(Type, Board, Color, FromIndex)
    end.

piece_moves(pawn, Board, Color, FromIndex) ->
    pawn_moves(Board, Color, FromIndex).

pawn_moves(Board, Color, FromIndex) ->
    #{name := PieceName, dirs := Dirs} = pieces:pawn(Color),
    OneStepIndex = FromIndex + Dirs,
    TwoStepIndex = FromIndex + Dirs * 2,
    Captures = [OneStepIndex - 1, OneStepIndex + 1],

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

    CaptureMoves = [Index || Index <- Captures, utils:is_enemy(Board, Index, Color)],

    TwoStepMoves ++ CaptureMoves.

% rook_moves(Board, Color, FromIndex) ->
%     #{name := PieceName, dirs := Dirs} = pieces:pawn(Color),


