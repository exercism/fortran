# Design

## Goal

Teach the `numbers` concept: Fortran's numeric types, their arithmetic, and conversion between them.

## Learning objectives

- Declare and use `double precision` arguments and results, alongside `integer` ones.
- Divide `double precision` numbers, and know that dividing two integers drops the fractional part.
- Mix `integer` and `double precision` in one expression, and know the result's type.
- Convert a `double precision` to an `integer` with `floor`.
- Convert an `integer` to `double precision` with `dble`.
- Find a floating-point remainder with `mod`, whose arguments must have the same type.

## Out of scope

- `real`: the introduction explains it, but the exercise uses only `double precision`, as the rest of the track does.
- `**`, `modulo`, `int`, `nint`, `ceiling`, `abs`, `min`, `max` and `sqrt`: the introduction shows them, but no task needs them.
- Comparing floating-point numbers, and `if`, which belong to the `conditionals` concept.
- Kinds, such as `int64` and `real64`, and integer overflow, which belong to the `kinds` concept.
- Formatting numbers for output, which belongs to the `string-formatting` concept.

## Concepts

- `numbers`: `integer` and `double precision`, arithmetic, integer division, and conversion between types.

## Prerequisites

- `booleans`, and through it `basics`: modules, functions, `intent(in)` and assigning a function's result.
  No task uses `logical`; `booleans` is a prerequisite only because the syllabus starts in a single line.

## Notes for maintainers

- The stub declares every function, since a missing one is a compile error.
  Each placeholder returns `-1` or `-1.0d0`, which no test expects, so every test fails on the stub.
- The tests come from `julia/currency-exchange`, with two changes in task 6: its cases with a denomination of 10000000000 and a result of 4017094016600 do not fit in a default `integer`, so they are replaced by a case with a denomination of 1000, and by the two examples from the instructions.
  Each task also has the instructions' example as a test.
- In task 6, `spread / 100` is `0` by integer division, so a solution that falls into that trap ignores the fee, and fails 5 of the task's 6 tests.
- `double precision` results are compared with the harness's absolute tolerance of 1e-8, which is enough for these values.
