# Main Character Runtime Sprite Sheet

File: `main-character-runtime-48x48.png`

## Purpose

This sheet is derived from `main-character-generated-transparent.png` and normalized for in-game use.

## Format

- Transparent PNG.
- Frame size: `48x48`.
- Sheet size: `192x192`.
- Grid: 4 columns x 4 rows.

## Rows

1. Down.
2. Left.
3. Right.
4. Up.

## Columns

1. Idle.
2. Walk step A.
3. Idle/recovery.
4. Walk step B.

## Current Use

`scenes/characters/Player.tscn` uses this sheet as a `Sprite2D` with `hframes = 4`, `vframes = 4`, and `frame = 0`.

