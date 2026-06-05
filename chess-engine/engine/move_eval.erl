-module(move_eval).
-export([evaluate/1]).

% Normalisatiefactor: bepaalt hoe steil de curve stijgt.
% tanh(500/400)*100 ≈ 78  (toren voor)
% tanh(320/400)*100 ≈ 66  (loper/paard voor)
% tanh(100/400)*100 ≈ 24  (pion voor)
-define(NORM_K, 400).

% Evalueert een bordpositie en retourneert een genormaliseerde score in het bereik -100.0 .. +100.0.
% Positief = wit staat beter, negatief = zwart staat beter.
evaluate(Board) ->
    normalize(raw_score(Board)).

% Berekent de ruwe centipuntenscore door materiaal en positiewaarden te sommeren.
% Positief = voordeel voor wit, negatief = voordeel voor zwart.
raw_score(Board) ->
    lists:foldl(
        fun(Index, Score) ->
            case element(Index, Board) of
                e -> Score;
                Piece ->
                    {Type, Color} = piece_utils:get_piece_info(Piece),
                    PstTable = eval_tables:pst(Type, Color),
                    Delta = pieces:value(Type) + element(Index, PstTable),
                    case Color of
                        white -> Score + Delta;
                        black -> Score - Delta
                    end
            end
        end,
        0,
        lists:seq(1, 64)
    ).

% Past tanh-normalisatie toe om de ruwe score te mappen naar -100.0 .. +100.0.
% De tanh-functie comprimeert grote waarden soepel naar de grenzen zonder harde knippen.
normalize(Raw) ->
    math:tanh(Raw / ?NORM_K) * 100.0.
