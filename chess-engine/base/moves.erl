-module(moves).
-export([pawn_moves/3]).

pawn_moves(Board, Color, FromIndex) ->
    #{pawn := Pawn, dir := Dir} = pieces:pawn(Color),
    OneStepIndex = FromIndex + Dir,
    TwoStepIndex = FromIndex + Dir * 2,

    OneStepMoves = case element(OneStepIndex, Board) of
            e -> [OneStepIndex];
            _ -> []
        end,

    TwoStepMoves = case {FromIndex, Color} of
            {X, black} when X >= 9 andalso X =< 16 ->
                case element(TwoStepIndex, Board) of
                    e -> OneStepMoves ++ [TwoStepIndex];
                    _ -> OneStepMoves
                end;
            {X, white} when X >= 49 andalso X =< 56 ->
                case element(TwoStepIndex, Board) of
                    e -> OneStepMoves ++ [TwoStepIndex];
                    _ -> OneStepMoves
                end;
            _ -> OneStepMoves
        end.



