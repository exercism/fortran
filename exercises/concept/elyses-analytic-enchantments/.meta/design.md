# Design

## Goal

Teach the `array-masks` concept: using `logical` masks to search, select, add up and change the elements of an array.

## Learning objectives

- Make a mask by comparing the result of `mod` on a whole array.
- Find the position of a value with `findloc` and `dim=1`, which gives `0` when the value is missing.
- Find the first element that meets a condition, by searching a mask for `.true.` with `findloc`.
- Select elements with `pack`.
- Add up some of the elements with the `mask` argument of `sum`.
- Choose between two values for each element with `merge`, or change some elements with `where`.

## Out of scope

- The `where` construct with `elsewhere`, `unpack`, the third argument of `pack`, and `back=` of `findloc`, which are in `about.md` only.
- `maxval` and the other reductions with a mask: the introduction shows them, but no task needs them.

## Concepts

- `array-masks`: logical masks, `pack`, `merge`, `where`, `findloc`, and the `mask` argument of reductions.

## Prerequisites

- `allocatable-arrays`, for the result of `odd_cards`; and through it `array-operations`, for whole-array comparisons, reductions and `dim=1`, `arrays`, `loops`, `conditionals`, `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `r/elyses-analytic-enchantments`.
  R's tasks 1, 3 and 4 need only `any` and `all`, which the `array-operations` concept already practises, so they are dropped.
  R's tasks 2 and 6 are tasks 1 and 2 here.
  R's task 5, the first odd card, is replaced by tasks 3 to 5, which practise `pack`, the `mask` argument and `merge`.
- R returns `-1` for a missing card; here a missing card gives `0`, which is what `findloc` returns, and can never be a position.
- `odd_cards` returns an array whose size depends on the stack.
  The stub declares it allocatable: a size of `count(mod(stack, 2) /= 0)` would give away the mask that the task needs.
- The stub's placeholders are `-1`, or arrays filled with `-1`, which no test expects, so every test fails on the stub.
