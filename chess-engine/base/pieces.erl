-module(pieces).
-export([pawn/1]).

pawn(white) ->
    #{ pawn => wp, dir => -8};

pawn(black) ->
    #{ pawn => bp, dir => 8}.