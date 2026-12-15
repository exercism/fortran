# Design

## Goal

Teach the `kinds` concept: kind parameters, the named kinds of `iso_fortran_env`, literals with a kind suffix, `selected_real_kind`, `huge`, and overflow.

## Learning objectives

- Declare and use integers and reals of named kinds, `int64` and `real32`, from `iso_fortran_env`.
- Read literals with a kind suffix, as the instructions and tests write them.
- Choose a real kind by its precision and range with `selected_real_kind`, and keep it in a named constant; check it with `precision` and `range`.
- Use `huge` to find the largest value of a kind.
- Detect a product that would overflow before computing it, for integers and for reals.
- Format numbers of any kind with `i0` and `f0.2`.

## Out of scope

- `selected_int_kind`, `tiny`, `epsilon`, `int(x, kind)` and `real(x, kind)`, and the kinds of `logical` and `character`, which are in the introduction or `about.md` but not needed by any task.
- Arrays and loops, which are up the prerequisite chain, but which no task needs.
- Overflow of sums, and of negative numbers: every amount is at least 1.

## Concepts

- `kinds`: kind parameters, `iso_fortran_env`, kind suffixes, `selected_real_kind`, `huge` and overflow.

## Prerequisites

- `string-formatting`: `write` into a buffer, and the `i0` and `f0.d` edit descriptors; and through it `strings` (allocatable strings and the `result` clause), `conditionals`, `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `csharp/hyperinflation-hits-hyperia`.
  - C#'s tasks use `long`, `float` and `decimal`.
    Fortran has no decimal type, so the user chose to replace it with a real kind chosen with `selected_real_kind(15, 307)`, in a named constant `salary_kind` that the student sets in task 3.
    The stub sets it to `kind(1.0)`, so that it compiles; task 3's tests check its `precision` and `range`, and task 4's tests include products that a `real32` cannot hold exactly.
  - C#'s floating-point results are written without a decimal part; here they are written with `f0.2`, as amounts of money.
- Integer overflow cannot be caught after the fact: the tests include products that wrap around to a negative number, and one, `4294967296 * 4294967297`, that wraps around to a positive one, so that a check for a negative result fails.
- Every amount is at least 1, so that the check cannot divide by zero, and `f0.2` never writes a number below 1, where GFortran leaves out the leading zero.
- The tests avoid literals beyond the range of a `real32`, written with `salary_kind`: with the stub's placeholder kind, they would be a compile error, which fails every test.
  So the longest salary is `2.0_salary_kind**test_power`, calculated when the program runs.
- The tests of the longest amounts come last, since a buffer that is too short stops the program.
- The tests write half of `huge(0_int64)` as a literal, since `huge(0_int64) / 2` gives an integer-division warning.
