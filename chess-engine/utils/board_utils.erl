-module(board_utils).
-export([is_valid_index/1, is_in_bounds/3, is_under_attack/3]).

is_valid_index(Index) ->
    Index >= 1 andalso Index =< 64.

is_in_bounds(Dir, From, To) ->
    ColumnFrom = (From - 1) rem 8,
    ColumnTo   = (To   - 1) rem 8,
    RowFrom    = (From - 1) div 8,
    RowTo      = (To   - 1) div 8,

    ColumnDelta = ColumnTo - ColumnFrom,          
    RowDelta = RowTo - RowFrom,

    case Dir of
        %% Rook
         1  -> ColumnDelta =:= 1,  RowDelta =:= 0;
        -1  -> ColumnDelta =:= -1, RowDelta =:= 0;
         8  -> ColumnDelta =:= 0,  RowDelta =:= 1;
        -8  -> ColumnDelta =:= 0,  RowDelta =:= -1;

        %% Bishop
         7  -> ColumnDelta =:= -1, RowDelta =:= 1;
         9  -> ColumnDelta =:= 1,  RowDelta =:= 1;
        -7  -> ColumnDelta =:= 1,  RowDelta =:= -1;
        -9  -> ColumnDelta =:= -1, RowDelta =:= -1;

        %% Knight
        _ when abs(Dir) =:= 6;
               abs(Dir) =:= 10;
               abs(Dir) =:= 15;
               abs(Dir) =:= 17 ->
            (abs(ColumnDelta) =:= 2 andalso abs(RowDelta) =:= 1) orelse
            (abs(ColumnDelta) =:= 1 andalso abs(RowDelta) =:= 2);

        %% Extra fallback
        _ ->
            false
    end.

is_under_attack(Board, Color, CheckIndex) ->
    OpponentColor = piece_utils:opponent(Color),
    AttackedSquares = attack_gen:generate_targeting(Board, CheckIndex, OpponentColor),
    lists:member(CheckIndex, AttackedSquares).