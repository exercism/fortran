# Design

## Goal

Teach the `randomness` concept: `random_number` on scalars and arrays, scaling to a range, random integers and choices, and shuffling.

## Learning objectives

- Call the subroutine `random_number` to get a random `double precision` number from 0 up to 1.
- Fill an array with random numbers in one call.
- Scale and shift a random number to another range of reals.
- Turn a random number into a random integer in a range, with both ends included and equally likely.
- Choose a random element of a string.
- Choose several different elements of an array, with the Fisher–Yates shuffle.

## Out of scope

- `random_seed`, which the introduction mentions: the tests cannot check a seed, since sequences depend on the compiler.
- Non-uniform distributions and `random_init` (Fortran 2018), which are in `about.md` only.

## Concepts

- `randomness`: `random_number`, scaling, random integers and choices, shuffling, and seeding.

## Prerequisites

- `string-formatting`: `write` into a string, for task 2; and through it `array-operations`, for whole-array arithmetic in task 5, `arrays`, for fixed-size arrays, array results and sections, `subroutines`, for `call`, `loops`, `strings`, `conditionals`, `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `julia/captains-log`.
  - Task 5, `random_stardates`, is new: it practises `random_number` on an array.
  - Julia's task 6 is optional and untested (other argument types); it is dropped.
- The tests check properties of many samples, not exact values.
  Each statistical limit is at least 10 standard deviations from its expected value, and each "comes up" test has a chance of failing below 1e-40, so a correct solution never fails by chance in practice.
  Counting the two ends of task 4's range takes 10,000,000 samples, to catch a solution that rounds a random stardate, which gives them half as often as the others.
  Julia's test of uniform stardates (χ² < 10) fails about once in 150 runs; these tests do not copy it.
- The tests that a value at each end of a range comes up (`NCC-1000`, `NCC-9999`, `41000.0`, `42000.0`) catch the usual off-by-one mistakes; checked: a scale of `8999` in task 2, `10000` in task 4, and `9` classes in task 1 each fail.
  A solution that does not shuffle in task 6 fails the tests of how often each starship is picked.
- Rounding a stardate from task 3 for task 4, with `nint`, gives the ends of the range half as often; the last test of task 4 catches it, and a hint warns about it.
- Variables of the test program start with `test_`, so that they cannot clash with names in a student's module.
- On the stub, 4 tests pass: the sizes of the results of tasks 5 and 6, which the stub's declarations give.
- The tests take about a second to run, mostly for the million registry numbers of task 2 and the 10,000,000 stardates of task 4.
