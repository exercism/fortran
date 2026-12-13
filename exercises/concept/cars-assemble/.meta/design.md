# Design

## Goal

Teach the `conditionals` concept: comparison operators, and choosing which statements to run with `if`.

## Learning objectives

- Compare integers with `==` and `<=`.
- Write an `if` construct with several `else if` blocks and an `else` block.
- Know that the conditions are tested in order, so that a later condition can rely on the earlier ones being false.
- Set a function's result on every path through an `if` construct.

## Out of scope

- The one-line `if` statement: the introduction shows it, but the exercise does not need it.
- Comparing floating-point numbers with a tolerance: the exercise compares only integers.
- Named `if` constructs, `merge`, and the older forms of the operators, such as `.eq.`, which are in `about.md` only.
- `select case`, which belongs to the `select-case` concept.

## Concepts

- `conditionals`: comparison operators, and the `if` construct with `else if` and `else`.

## Prerequisites

- `numbers`: `double precision` results, mixed arithmetic and `floor`; and through it `booleans` and `basics`.

## Notes for maintainers

- The stub declares every function, since a missing one is a compile error.
  Each placeholder returns `-1` or `-1.0d0`, which no test expects, so every test fails on the stub.
- The tests come from `julia/cars-assemble`, with five more: `success_rate(2)` and `success_rate(7)`, inside their bands, so that a solution that lists single speeds fails; `success_rate(8)`, the last speed in its band; and the instructions' examples for tasks 2 and 3, at speed `6`.
- Julia compares the floating-point results within `1e-3`; here the harness compares `double precision` results within `1e-8`, which these values meet.
