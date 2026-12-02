# Advent of Code — Elixir

My [Advent of Code](https://adventofcode.com/) solutions, written in Elixir.

Advent of Code is an Advent calendar of small programming puzzles for a variety of skill
sets and skill levels that can be solved in any programming language you like. People use
them as interview prep, company training, university coursework, practice problems, a
speed contest, or to challenge each other.

This repository consolidates what used to be four separate repositories
(`advent_of_code_22_ex` … `advent_of_code_25_ex`), with their full commit history preserved.
From 2026 on, new years are added directly here.

## Structure

Each year is a **self-contained Mix umbrella project** in its own top-level directory. They
are independent: no shared dependencies, no shared build, nothing to configure across years.

```
.
├── 2022/                   # umbrella project for Advent of Code 2022
│   ├── apps/               # one app per puzzle
│   ├── config/
│   ├── mix.exs
│   └── README.md
├── 2023/
├── 2024/
├── 2025/
├── 2026/
└── README.md               # you are here
```

Within a year, every puzzle is a separate umbrella app under `apps/`, laid out the same way:

```
apps/d10_factory/
├── files/
│   ├── example.txt         # the small sample from the puzzle statement
│   └── sample.txt          # my personal puzzle input
├── lib/                    # the solution
├── test/
└── mix.exs
```

App naming changed over the years and has been left as it was in each original repository
(`calorie_counting` in 2022, `day_09_mirage_maintenance` in 2023, `d10_factory` from 2024 on).

## Years

| Year | Puzzles | Last solved | Project |
| ---- | ------- | ----------- | ------- |
| 2026 | days 1–2 | day 2, part 2 | [`2026/`](2026) |
| 2025 | days 1–10 | day 10, part 1 | [`2025/`](2025) |
| 2024 | days 1–11 | day 11, part 1 | [`2024/`](2024) |
| 2023 | days 1–9  | day 9          | [`2023/`](2023) |
| 2022 | days 1–6  | day 6          | [`2022/`](2022) |

Each year's own `README.md` has its original notes and star count.

## Starting a new day

From 2026 on, each year has a template app at `apps/d00_example`. To start a day, copy it
and rename it:

```sh
cd 2026/apps
cp -r d00_example d02_puzzle_name
# rename D00Example / d00_example in mix.exs, lib/, test/ and .gitignore
```

Then paste the puzzle's example into `files/example.txt` and your input into `files/sample.txt`.

## Running

Work from inside the year you care about — every `mix` command is scoped to that umbrella:

```sh
cd 2026
mix compile
iex -S mix
```

Then call a puzzle's solution from the shell, passing the input file:

```elixir
iex> D10Factory.solve("apps/d10_factory/files/sample.txt")
```

Entry points are not uniform across years — check the day's module in `lib/` for the
function it exposes (`solve/1`, `blink/2`, and so on).

## Requirements

Elixir and Erlang/OTP (developed against Elixir 1.13+ / OTP 28). No external dependencies —
every solution is plain Elixir standard library.
