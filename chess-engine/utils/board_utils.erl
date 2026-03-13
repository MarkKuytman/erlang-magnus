-module(board_utils).
-export([is_valid_index/1, is_in_bounds/3, is_under_attack/3]).

is_valid_index(Index) ->
    Index >= 1 andalso Index =< 64.

% Controleert of een zet van From naar To binnen de grenzen van het bord blijft, rekening houdend met de richting van de beweging.
% Dit is vooral belangrijk voor stukken zoals de knight, die in L-vorm bewegen, en om te voorkomen dat stukken van de ene kant van het bord naar de andere "wrapen".
is_in_bounds(Dir, From, To) ->
    ColumnFrom = (From - 1) rem 8,          % Bereken de kolom van de startpositie (0-7)
    ColumnTo   = (To   - 1) rem 8,          % Bereken de kolom van de doelpositie (0-7)
    RowFrom    = (From - 1) div 8,          % Bereken de rij van de startpositie (0-7)
    RowTo      = (To   - 1) div 8,          % Bereken de rij van de doelpositie (0-7)

    ColumnDelta = ColumnTo - ColumnFrom,    % Bereken het verschil (delta) in kolommen      
    RowDelta = RowTo - RowFrom,             % Bereken het verschil (delta) in rijen

    case Dir of
        %% Rook
        1  -> ColumnDelta =:= 1,  RowDelta =:= 0;           % De beweging is horizontaal naar rechts.
        -1  -> ColumnDelta =:= -1, RowDelta =:= 0;          % De beweging is horizontaal naar links.
        8  -> ColumnDelta =:= 0,  RowDelta =:= 1;           % De beweging is verticaal naar beneden.
        -8  -> ColumnDelta =:= 0,  RowDelta =:= -1;         % De beweging is verticaal naar boven.

        %% Bishop
        7  -> ColumnDelta =:= -1, RowDelta =:= 1;           % De beweging is links-diagonaal naar beneden.
        9  -> ColumnDelta =:= 1,  RowDelta =:= 1;           % De beweging is rechts-diagonaal naar beneden.
        -7  -> ColumnDelta =:= 1,  RowDelta =:= -1;         % De beweging is rechts-diagonaal naar boven.
        -9  -> ColumnDelta =:= -1, RowDelta =:= -1;         % De beweging is links-diagonaal naar boven.

        %% Knight
        _ when abs(Dir) =:= 6;                                          % De beweging is in een L-vorm.
            abs(Dir) =:= 10;                                            % "
            abs(Dir) =:= 15;                                            % "
            abs(Dir) =:= 17 ->                                          % "
        (abs(ColumnDelta) =:= 2 andalso abs(RowDelta) =:= 1) orelse     % L-vorm: 2 kolommen en 1 rij
        (abs(ColumnDelta) =:= 1 andalso abs(RowDelta) =:= 2);           % L-vorm: 1 kolom en 2 rijen

        %% Extra fallback
        _ ->
            false
    end.

is_under_attack(Board, Color, CheckIndex) ->
    OpponentColor = piece_utils:opponent(Color),
    AttackedSquares = attack_gen:generate_targeting(Board, CheckIndex, OpponentColor),
    lists:member(CheckIndex, AttackedSquares).