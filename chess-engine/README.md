# A Basic Erlang 'Chess Engine'

## Install Erlang

Follow one of the platform instructions below to install Erlang/OTP before running this project.

### macOS

- Homebrew:

```bash
brew install erlang
```

Verify: start the shell with `erl` and confirm the Eshell banner shows the OTP version.

### Windows

Download the official installer from Erlang/OTP or Erlang Solutions and run it.

Verify: run `erl` in PowerShell or CMD and confirm the Eshell banner appears.

## Building Binaries

Open a terminal in the root folder: 'chess-engine'.

First one has to compile the build module with following command;

```Powershell
erlc -o ./ebin/ build.erl
```

## Usage

### CLI Interpeted

Open a terminal in the root folder: 'chess-engine'.

```Powershell
erl -pa ebin
```

This brings you into the Erlang CLI, from here first-things-first; compile the erlang modules by running the following.

```Erlang CLI
build:all().
```

After `build:all().` the project's `.beam` files are available on the `ebin` path and you can interact with the engine from the Erlang shell.

Below are common commands and examples showing how to use the modules from the Erlang CLI.

1. Create a new starting board

```Erlang CLI
B = board:new().
```

2. Compute legal moves for a piece at a given index

```Erlang CLI
Moves = move_gen:generate(B, 53).
```

3. Make a move (produce a new board tuple)

```Erlang CLI
NewB = board:move(B, 53, 45).
```

4. Query squares attacked by a side or by a piece

```Erlang CLI
AllAttacksByOpponent = attack_gen:generate(B, white).
PieceAttacks = attack_gen:generate_targeting(B, 53, white).
```

5. Inspect piece info or piece definitions

```Erlang CLI
piece_utils:get_piece_info(wp).
pieces:rook(white).
```

6. Check whether a square is under attack

```Erlang CLI
board_utils:is_under_attack(B, white, 45).
```

7. Rebuild or clean

```Erlang CLI
build:clean().
build:all().
```

### Index mapping (grid coordinates → tuple index)

The board is represented as a 64-element tuple with indices 1..64. Index 1 corresponds to `a8` and index 64 corresponds to `h1` (row-major top-to-bottom). Use this formula to convert a file/rank to an index:

$$
Index = (8 - Rank) * 8 + File
$$

Where `File` is 1 for `a`, 2 for `b`, … 8 for `h`, and `Rank` is the chess rank (1..8). Example: `e2` → `(8-2)*8 + 5 = 53`.

### Starting board

```Erlang
{
	br, bn, bb, bk, bq, bb, bn, br,
	1   2   3   4   5   6   7   8
	bp, bp, bp, bp, bp, bp, bp, bp,
	9   10  11  12  13  14  15  16
	e,  e,  e,  e,  e,  e,  e,  e,
	17  18  19  20  21  22  23  24
	e,  e,  e,  e,  e,  e,  e,  e,
	25  26  27  28  29  30  31  32
	e,  e,  e,  e,  e,  e,  e,  e,
	33  34  35  36  37  38  39  40
	e,  e,  e,  e,  e,  e,  e,  e,
	41  42  43  44  45  46  47  48
	wp, wp, wp, wp, wp, wp, wp, wp,
	49  50  51  52  53  54  55  56
	wr, wn, wb, wq, wk, wb, wn, wr
	57  58  59  60  61  62  63  64
}.
```
