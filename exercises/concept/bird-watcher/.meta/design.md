# Design

## Goal

Teach the `array-operations` concept: working on whole arrays, without loops, with element-by-element arithmetic and comparisons, and with reductions.

## Learning objectives

- Compare an array with a number, to get an array of logicals.
- Use `any` and `count` on an array of logicals.
- Use `sum` on a section of an array.
- Find the position of the largest element with `maxloc` and `dim=1`.
- Add two arrays element by element, and divide the result by a `double precision` number.

## Out of scope

- `product`, `minval`, `minloc` and `all`, which are in the introduction, but which no task needs.
- Reductions of empty arrays and integer overflow, which are in `about.md` only: every array in the tests has at least one element, and small counts.
- The `mask` argument, `findloc`, `pack` and `merge`, which belong to the `array-masks` concept.
- Changing the counts in place, with `intent(inout)` from the `subroutines` concept: task 2 returns a new array instead.

## Concepts

- `array-operations`: whole-array arithmetic and comparisons, and the reductions `sum`, `count`, `any`, `all`, `maxval`, `minval`, `maxloc` and `minloc`.

## Prerequisites

- `subroutines`, and through it `arrays`, for assumed-shape arguments, array results, `size`, sections and copying, `loops`, `conditionals`, `numbers`, `booleans` and `basics`.
  No task needs a subroutine; `subroutines` is a prerequisite only because of the order of the syllabus.

## Notes for maintainers

- Adapted from `julia/bird-watcher`, which comes from `csharp/bird-watcher`, with the same tasks and tests, plus:
  - each instructions example as a test;
  - more edge cases: a count for the whole week and for the first day only, busy days with exactly 5 birds, and days without birds at both ends;
  - task 6, `busiest_day`, which is new, so that the exercise practises `maxloc`; one test has a tie, which `maxloc` breaks by choosing the first.
- Averages are task 7 here, task 6 in Julia, since they are the hardest.
- Julia's increment changes the array in place; here it returns a new array, since `subroutines` came later in the syllabus when the exercise was written.
  `subroutines` is now a prerequisite, but a function keeps the task on whole-array arithmetic.
- Julia's instructions example for the averages gives the 5th and 6th days as `4.0` and `3.0`; the correct values are `3.0` and `4.0`, as here.
- `TesterMain` cannot compare `double precision` arrays, so the task 7 tests compare within 1e-8 in the test, and pass a logical.
  A failure message therefore says only that `T` was expected, so each description gives the two weeks, and one more test compares the sum of the averages with `assert_equal`, so that integer division shows up as `31.0` instead of `32.5`.
- The tests cannot tell whether a solution uses a loop; the instructions ask for whole-array operations, and the hints point to them.
- The stub's placeholders are `-1`, `.false.`, or arrays filled with `-1`; `.false.` makes the one test that expects `.false.` pass on the stub.
