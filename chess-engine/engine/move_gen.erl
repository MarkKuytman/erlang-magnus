-module(move_gen).
-export([generate/2, rook_moves/3, bishop_moves/3, knight_moves/3, queen_moves/3]).

% Deze functie genereert alle mogelijke (niet aanvallende) zetten voor een stuk op een gegeven index.
generate(Board, FromIndex) ->
    case element(FromIndex, Board) of
        e ->
            [];
        Piece ->
            {Type, Color} = piece_utils:get_piece_info(Piece),
            generate_moves(Type, Board, Color, FromIndex)
    end.

% Hieronder worden specifieke functies gedefinieerd voor het genereren van zetten voor elk type stuk.
% Deze functies maken gebruik van pattern matching om het type van het stuk te bepalen en roepen vervolgens de juiste vervolg-functies aan om de mogelijke zetten te berekenen.
generate_moves(pawn, Board, Color, FromIndex)   -> pawn_moves(Board, Color, FromIndex);
generate_moves(rook, Board, Color, FromIndex)   -> rook_moves(Board, Color, FromIndex);
generate_moves(bishop, Board, Color, FromIndex) -> bishop_moves(Board, Color, FromIndex);
generate_moves(knight, Board, Color, FromIndex) -> knight_moves(Board, Color, FromIndex);
generate_moves(queen, Board, Color, FromIndex)  -> queen_moves(Board, Color, FromIndex);
generate_moves(king, Board, Color, FromIndex)   -> king_moves(Board, Color, FromIndex).

% Deze tail-recursieve functie genereert zetten in een bepaalde richting (Dir) voor stukken die zich over meerdere velden kunnen bewegen (zoals torens, lopers en koningen).
ray_moves(Board, Color, FromIndex, Dir, Range) ->
    ray_moves(Board, Color, FromIndex, Dir, Range, 1, []).

% Base case: als de stap groter is dan het bereik van het stuk, retourneer de geaccumuleerde zetten.
ray_moves(_, _, _, _, Range, Step, Acc)
  when Step > Range ->
    lists:reverse(Acc);

% Recursive case: bereken de volgende index in de richting van de beweging en controleer of deze geldig is.
ray_moves(Board, Color, FromIndex, Dir, Range, Step, Acc) ->
    Index = FromIndex + Dir * Step,
    case board_utils:is_valid_index(Index) 
      andalso board_utils:is_in_bounds(Dir, FromIndex, Index) of
        false ->
            lists:reverse(Acc);
        true ->
            case element(Index, Board) of
                e ->
                    ray_moves(Board, Color, FromIndex, Dir, Range, Step + 1, [Index | Acc]);        % Als het veld leeg is, ga verder in dezelfde richting en voeg de index toe aan de lijst van mogelijke zetten.
                _Piece ->
                    case piece_utils:is_enemy(Board, Index, Color) of
                        true  -> lists:reverse([Index | Acc]);
                        false -> lists:reverse(Acc)
                    end
            end
    end.

% Hieronder worden specifieke functies gedefinieerd voor het genereren van zetten voor elk stuktype.
rook_moves(Board, Color, FromIndex) ->
    #{dirs := Dirs, range := Range} = pieces:rook(Color),       % Haal de bewegingsrichtingen en het bereik van de toren op uit de pieces-module.
    lists:flatmap(                                              % Gebruik flatmap om de resultaten van ray_moves voor elke richting te combineren tot één lijst van mogelijke zetten.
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

% De functies voor knight_moves en king_moves zijn anders omdat deze stukken zich op een unieke manier bewegen die niet eenvoudig kan worden afgehandeld door ray_moves.
knight_moves(Board, Color, FromIndex) ->
    #{dirs := Dirs} = pieces:knight(Color),                                         % Haal de bewegingsrichtingen van de knight op uit de pieces-module.
    lists:flatmap(                                                                  % Gebruik flatmap om de resultaten van de mogelijke zetten voor elke richting te combineren tot één lijst van mogelijke zetten.
        fun(Dir) ->                                                                 % Definieer een higher-order functie die wordt toegepast op elke richting in Dirs.
            ToIndex = FromIndex + Dir,
            case board_utils:is_valid_index(ToIndex) 
              andalso board_utils:is_in_bounds(Dir, FromIndex, ToIndex) of
                false ->                                                            % Failed case: als de doelindex ongeldig is, retourneer een lege lijst.
                    [];                                                             
                true ->                                                             % Success case: 
                  case element(ToIndex, Board) of
                    e ->
                        [ToIndex];                                                  % Controleer of de doelindex leeg is 
                    _Piece ->                                                       
                        case piece_utils:is_enemy(Board, ToIndex, Color) of         % Controleer of de doelindex een vijandelijk stuk bevat
                            true  -> [ToIndex];                                     % Retourneer de index als een geldige zet
                            false -> []                                             % Failed case: als de doelindex een vijand bevat, retourneer een lege lijst.
                        end
                end
            end
        end,
        Dirs
    ).

% Vrij vergelijkbaar met knight_moves, maar met extra logica om te controleren of de koning niet in een veld beweegt dat onder aanval staat.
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

% De functie voor het genereren van zetten voor de pion is uniek vanwege de speciale regels die van toepassing zijn op pionnen, 
% zoals de mogelijkheid om twee stappen vooruit te gaan vanaf hun startpositie. 
% Ook was deze functie als eerste ontwikkeld, waardoor deze een andere structuur heeft dan de functies voor de andere stukken.
pawn_moves(Board, Color, FromIndex) ->
    #{dirs := Dirs} = pieces:pawn(Color),
    OneStepIndex = FromIndex + Dirs,
    TwoStepIndex = FromIndex + Dirs * 2,
    Captures = [OneStepIndex - 1, OneStepIndex + 1],    %% TODO: Add 'En Passant' 


    OneStepMoves = case element(OneStepIndex, Board) of             % Controleer of de index één stap vooruit leeg is
            e -> [OneStepIndex];
            _ -> []
        end,

    TwoStepMoves = case {FromIndex, Color} of                       % Controleer of de pion zich op zijn startpositie bevindt (2e rij voor zwart, 7e rij voor wit)
            {Index, black} when Index >= 9 andalso Index =< 16 ->
                case element(TwoStepIndex, Board) of
                    e -> OneStepMoves ++ [TwoStepIndex];            % Controleer of de index twee stappen vooruit leeg is
                    _ -> OneStepMoves                               % Als de index twee stappen vooruit niet leeg is, retourneer alleen de mogelijke zetten van één stap vooruit.
                end;
            {Index, white} when Index >= 49 andalso Index =< 56 ->
                case element(TwoStepIndex, Board) of
                    e -> OneStepMoves ++ [TwoStepIndex];            % Controleer of de index twee stappen vooruit leeg is
                    _ -> OneStepMoves                               % Als de index twee stappen vooruit niet leeg is, retourneer alleen de mogelijke zetten van één stap vooruit.
                end;
            _ -> OneStepMoves                                       % Als de pion niet op zijn startpositie staat, retourneer alleen de mogelijke zetten van één stap vooruit.
        end,

    CaptureMoves = [Index || Index <- Captures, piece_utils:is_enemy(Board, Index, Color)],     % Doormiddel van list recursie, filter de mogelijke capture zetten door te controleren of er een vijandelijk stuk op de doelindex staat.

    TwoStepMoves ++ CaptureMoves.                                   % Breng de mogelijke zetten van één of twee stappen vooruit samen met de mogelijke capture zetten en retourneer het resultaat.
