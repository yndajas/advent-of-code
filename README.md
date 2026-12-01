# Advent of Code solutions

My solutions to [Advent of Code](https://adventofcode.com) puzzles

## Stars by year and language

Parts solved in more than one language don't earn additional stars.

| year  | stars     | Ruby | TypeScript | other                             |
| ----- | --------- | ---- | ---------- | --------------------------------- |
| 2026  | 2 / 24    | 2    |            |                                   |
| 2025  | 16 / 24   | 16   |            |                                   |
| 2024  | 40 / 50   |      | 40         | C# (8), Go (4), Rust (4)          |
| 2023  | 10 / 50   |      | 10         |                                   |
| 2022  | 10 / 50   | 10   |            |                                   |
| 2021  | 0 / 50    |      |            |                                   |
| 2020  | 0 / 50    |      |            |                                   |
| 2019  | 0 / 50    |      |            |                                   |
| 2018  | 0 / 50    |      |            |                                   |
| 2017  | 4 / 50    | 4    |            |                                   |
| 2016  | 10 / 50   | 10   |            |                                   |
| 2015  | 12 / 50   | 12   | 4          | Lua (4)                           |
| total | 104 / 548 | 54   | 54         | C# (8), Go (4), Lua (4), Rust (4) |

## Getting the prompt and input

These are available at
<https://adventofcode.com/THE_YEAR/day/THE_DAY_WITHOUT_ZERO_PADDING>. To get
them locally, paste your Advent of Code cookie into the `.env` file and run the
script `script/start.zsh` (or `script/download.zsh`) with the year and day.

## Linking to assets (inputs and prompts)

The solution files in this repo rely on an associated assets repo (mine is
stored privately on GitHub). The assets repo should have top-level folders for
each year and `input` and `prompts` folders within each year folder. Within the
prompts and input folders, there should be a file per day, named with the day
zero-padded and suffixed with `.html` for prompts and `.txt` for inputs.

The path to the assets repo should be set in the `.env` file. With this set up,
running `script/download.zsh` or `script/start.zsh` should sort the rest out.

## LLM usage

Puzzle solutions are *always* written by hand. An LLM has been used on parts of
the tooling in `script/`, though most of that is handwritten too (with initial
inspiration from [@cgsdev0](https://github.com/cgsdev0/advent-of-code) for the
download/browse/start scripts).
