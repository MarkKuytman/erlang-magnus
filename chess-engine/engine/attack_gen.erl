-module(attack_gen).
-export([generate/2, generate_targeting/3]).

% Deze functie genereert een lijst van alle velden die worden aangevallen door stukken van de tegenstander van de gegeven kleur.
generate(Board, SideColor) ->
    OpponentColor = piece_utils:opponent(SideColor),
    lists:usort(lists:flatmap(                                          % Gebruik usort om dubbele indexen te verwijderen, en flatmap om de resultaten van de functie toe te passen op elk veld van het bord en deze samen te voegen tot één lijst.
        fun(Index) ->                                                   % Gebruik een higher-order functie om een functie toe te passen op elk veld van het bord, waarbij Index de huidige veldindex is.
            case element(Index, Board) of
                e -> [];
                Piece ->
                    generate_targeting(Board, Index, OpponentColor)
            end
        end,
        lists:seq(1, tuple_size(Board))                                 % Genereer een lijst van indexen van 1 tot de grootte van het bord (64) en pas de functie toe op elk index.
    )).

% Deze functie genereert een lijst van alle velden die worden aangevallen door een specifiek stuk op een gegeven index.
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

% Hieronder worden specifieke functies gedefinieerd voor het genereren van aanvalzetten voor elk type stuk.
% Deze functies maken gebruik van pattern matching om het type van het stuk te bepalen en roepen vervolgens de juiste vervolg-functies aan om de mogelijke zetten te berekenen.
attack_squares(pawn, Board, Color, FromIndex)   -> pawn_attack_squares(Color, FromIndex);
attack_squares(king, Board, Color, FromIndex)   -> king_attack_squares(Board, Color, FromIndex).
attack_squares(rook, Board, Color, FromIndex)   -> move_gen:rook_moves(Board, Color, FromIndex);
attack_squares(bishop, Board, Color, FromIndex) -> move_gen:bishop_moves(Board, Color, FromIndex);
attack_squares(knight, Board, Color, FromIndex) -> move_gen:knight_moves(Board, Color, FromIndex);
attack_squares(queen, Board, Color, FromIndex)  -> move_gen:queen_moves(Board, Color, FromIndex);

pawn_attack_squares(Color, FromIndex) ->                                % De aanvalsmogelijkheden van een pion zijn beperkt tot de twee diagonaal vooruit liggende velden.
    #{dirs := Dir} = pieces:pawn(Color),
    OneStepIndex = FromIndex + Dir,                                     % Bereken de index van een enkele stap vooruit
    Captures = [OneStepIndex - 1, OneStepIndex + 1],                    % Bereken de indexen van de twee diagonaal vooruit liggende velden (links en rechts)
    [Index || Index <- Captures, board_utils:is_valid_index(Index)].    % Filter & retourneer de mogelijke aanvalsmogelijkheden door te controleren of de indexen geldig zijn (binnen het bord).

king_attack_squares(Board, Color, FromIndex) ->                         % De aanvalsmogelijkheden van de koning zijn beperkt tot de acht direct aangrenzende velden.
    #{dirs := Dirs} = pieces:king(Color),
    lists:flatmap(
        fun(Dir) ->                                                                 % Gebruik een higher-order functie om een functie toe te passen op elke richting van de koning, waarbij Dir de huidige richting is.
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