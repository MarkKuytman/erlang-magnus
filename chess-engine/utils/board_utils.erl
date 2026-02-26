-module(board_utils).
-export([is_valid_index/1]).

is_valid_index(Index) ->
    Index >= 1 andalso Index =< 64.