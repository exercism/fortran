# Design

## Goal

Teach the `basics` concept: enough Fortran to understand the structure of an Exercism exercise.

## Learning objectives

- Recognize the structure of a module: constants, `contains`, then functions.
- Set the value of a `parameter` constant, and use it in a function.
- Write the body of a function that returns a result by assigning to the function's name.
- Use `+`, `-` and `*` on integers.
- Call a function from inside another function.

## Out of scope

- Division, and every type other than `integer`.
- The `result` clause, and intents other than `intent(in)`.
- Conditionals, strings, arrays, and anything else beyond the minimum for a first exercise.
- Writing declarations from nothing: the introduction explains them, but the stub has to provide them.

## Concepts

- `basics`: modules, functions, integer arithmetic and constants.

## Prerequisites

There are no prerequisites.

## Notes for maintainers

- The stub declares the constant and every function, unlike the versions on other tracks, where the student defines them.
  In Fortran a missing name is a compile error, so the student would see no test results until all four tasks were finished.
- The placeholder is always -1, which is never an expected value.
