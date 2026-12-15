# Design

## Goal

Teach the `loops` concept: repeating statements with `do` loops.

## Learning objectives

- Write a counted `do` loop over a number of times known in advance, with its own `integer` loop variable.
- Know that a counted loop whose first value is past its last runs zero times.
- Write a `do while` loop that runs until a condition becomes false, and count the times round.
- Build up a result in a loop, starting from a copy of an `intent(in)` argument.

## Out of scope

- The step of a counted loop, the endless `do`, `exit` and `cycle`: the introduction shows them, but no task needs them.
- Named loops, which are in `about.md` only.
- Loops over arrays, which belong to the `arrays` concept.

## Concepts

- `loops`: counted `do` loops and `do while` loops.

## Prerequisites

- `strings`, and through it `conditionals`, for `if` with `else if` in the interest bands and comparisons in the loop condition, `numbers`, `booleans` and `basics`.
  No task needs strings; `strings` is a prerequisite only because the syllabus is a single line up to `loops`.

## Notes for maintainers

- Adapted from `csharp/interest-is-interesting`, the source named in the roadmap.
  Its tasks 1 to 3 practise only `conditionals`, and its task 4 a `do while` loop.
  Task 4 here, `balance_after_years`, is new, so that the exercise also practises a counted `do` loop; the C# task 4 is task 5 here.
- C# uses `decimal` and `float`; here every amount and rate is a `double precision`, compared by the harness within 1e-8.
  The C# test with a balance of 898124017.826243404425 is dropped, since at that size a `double precision` cannot be compared within 1e-8.
- The expected values were computed with IEEE double precision, as `balance * rate / 100`; other orders of the same operations differ by far less than 1e-8.
- The stub declares every function, since a missing one is a compile error.
  Each placeholder returns `-1` or `-1.0d0`, which no test expects, so every test fails on the stub.
