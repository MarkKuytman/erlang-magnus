-module(board).
-export([new/0]).

new() -> 
    [
        ['BR','BN','BB','BK','BQ','BB','BN','BR'],
        ['BP','BP','BP','BP','BP','BP','BP','BP'],
        [],
        [],
        [],
        [],
        ['WP','WP','WP','WP','WP','WP','WP','WP'],
        ['WR','WN','WB','WQ','WK','WB','WN','WR']
    ].