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
- Returning an allocatable array, which the `allocatable-arrays` concept already practises: the stub declares the size of `odd_cards`' result.

## Concepts

- `array-masks`: logical masks, `pack`, `merge`, `where`, `findloc`, and the `mask` argument of reductions.

## Prerequisites

- `allocatable-arrays`, and through it `array-operations`, for whole-array comparisons, reductions and `dim=1`, `arrays`, `loops`, `conditionals`, `numbers`, `booleans` and `basics`.
  No task needs an allocatable array; `allocatable-arrays` is a prerequisite only because of the order of the syllabus.

## Notes for maintainers

- Adapted from `r/elyses-analytic-enchantments`.
  R's tasks 1, 3 and 4 need only `any` and `all`, which the `array-operations` concept already practises, so they are dropped.
  R's tasks 2 and 6 are tasks 1 and 2 here.
  R's task 5, the first odd card, is replaced by tasks 3 to 5, which practise `pack`, the `mask` argument and `merge`.
- R returns `-1` for a missing card; here a missing card gives `0`, which is what `findloc` returns, and can never be a position.
- `odd_cards` returns an array whose size depends on the stack.
  Rather than making it allocatable, the stub declares the result's size as `count(mod(stack, 2) /= 0)`.
  This shows the mask that the task needs, so the task practises `pack` itself, not finding the mask.
- No test of `odd_cards` has a stack without odd cards: the result would be empty, and the stub's empty placeholder would pass it.
- The stub's placeholders are `-1`, or arrays filled with `-1`, which no test expects, so every test fails on the stub.
