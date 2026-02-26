-module(move_utils).
-export([is_dir_ok/3]).

is_dir_ok(Dir, From, To) ->
    FileFrom = (From - 1) rem 8,
    FileTo   = (To - 1) rem 8,
    RankFrom = (From - 1) div 8,
    RankTo   = (To - 1) div 8,

    case Dir of
        1  -> FileTo > FileFrom, RankTo =:= RankFrom;       % Right
       -1  -> FileTo < FileFrom, RankTo =:= RankFrom;       % Left
        8  -> FileTo =:= FileFrom, RankTo > RankFrom;       % Down
       -8  -> FileTo =:= FileFrom, RankTo < RankFrom;       % Up
        7  -> FileTo < FileFrom, RankTo > RankFrom;         % Down & Lef
        9  -> FileTo > FileFrom, RankTo > RankFrom;         % Down & Right
       -7  -> FileTo > FileFrom, RankTo < RankFrom;         % Up & Right
       -9  -> FileTo < FileFrom, RankTo < RankFrom;         % Up & Left
        _  -> false                                         % Default on wildcard
    end.