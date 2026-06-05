# erlang-magnus

A chess engine written in Erlang/OTP, originally developed as a university assignment exploring the functional programming paradigm. The project has since grown beyond the initial scope, with ongoing work on concurrent move search using OTP supervisors and workers.

## Structure

```
chess-engine/
  engine/        board, move generation, attack detection, position evaluation
  utils/         board and piece utilities
  build.erl      compile helper
```

## Features

- 64-element tuple board representation
- Legal move generation for all piece types
- Attack square detection
- Position evaluation via material values and piece-square tables, normalised to a -100..+100 score
- Concurrent minimax search using OTP supervisors and workers (in development)

## Quick start

Requires Erlang/OTP. See `chess-engine/README.md` for install instructions and full API reference.

```powershell
cd chess-engine
erlc -o ./ebin/ build.erl
erl -pa ebin
```

```erlang
build:all().
B = board:new().
move_gen:generate(B, 53).       % legal moves for piece at index 53 (e2)
board:move(B, 53, 45).          % apply move e2 -> e3
move_eval:evaluate(B).          % position score: -100.0 (black) .. +100.0 (white)
```

## Board index mapping

Row-major, top-to-bottom. Index 1 = a8, index 64 = h1.

```
Index = (8 - Rank) * 8 + File
```

Example: e2 = (8-2)\*8 + 5 = 53
