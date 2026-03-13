-module(piece_utils).
-export([is_enemy/3, get_piece_info/1, opponent/1]).

% Deze functie creërt een tuple met het type en de kleur van een stuk op basis van zijn naam. 
% Het gebruikt pattern matching om de naam van het stuk te koppelen aan zijn eigenschappen.
get_piece_info(Piece) ->
    Color =
        case Piece of                                       % Case switch op de naam van het stuk om de kleur te bepalen.
            wp -> white; wn -> white; wb -> white;
            wr -> white; wq -> white; wk -> white;
            bp -> black; bn -> black; bb -> black;
            br -> black; bq -> black; bk -> black
        end,
    Type =
        case Piece of                                       % Case switch op de naam van het stuk om het type te bepalen.
            wp -> pawn; bp -> pawn;
            wn -> knight; bn -> knight;
            wb -> bishop; bb -> bishop;
            wr -> rook;   br -> rook;
            wq -> queen;  bq -> queen;
            wk -> king;   bk -> king
        end,
    {Type, Color}.                                          % Retourneer een tuple met het type en de kleur van het stuk.

% Deze functie controleert of een stuk op een bepaald index een vijandelijk stuk is ten opzichte van de gegeven kleur.
is_enemy(Board, Index, Color) ->
    case element(Index, Board) of
        e -> false;
        PieceName -> 
            {_Type, PieceColor} = get_piece_info(PieceName),
            PieceColor =/= Color
    end.

% Retourneert de tegenstander van de gegeven kleur door middel van pattern matching.
opponent(white) -> black;
opponent(black) -> white.