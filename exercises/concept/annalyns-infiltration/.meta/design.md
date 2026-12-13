# Design

## Goal

Teach the `booleans` concept: the `logical` type and its operators.

## Learning objectives

- Read and complete functions with `logical` arguments and a `logical` result.
- Use the literals `.true.` and `.false.`.
- Use `.not.`, `.and.` and `.or.`.
- Combine operators in one expression, using precedence or parentheses.

## Out of scope

- `.eqv.` and `.neqv.`: the introduction explains them, but no task needs them.
- Comparison operators and `if`, which belong to the `conditionals` concept.
- Short-circuit evaluation, which Fortran does not guarantee, and which no task can depend on.
- Converting between `logical` and numbers, and kinds of `logical`.

## Concepts

- `booleans`: the `logical` type, `.true.` and `.false.`, and the logical operators.

## Prerequisites

- `basics`: modules, functions, `intent(in)` and assigning a function's result.

## Notes for maintainers

- The stub declares every function, since a missing one is a compile error.
- Each placeholder returns `.false.`, so the tests whose expected value is `.false.` pass on the stub: 16 of the 30.
  With only two values, no placeholder can fail every test.
- The tests cover every combination of arguments, as on the Julia track: 2, 8, 4 and 16 cases for the four tasks.
