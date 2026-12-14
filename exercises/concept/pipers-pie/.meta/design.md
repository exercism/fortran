# Design

## Goal

Teach the `recursion` concept: recursive functions with the `recursive` keyword and a `result` clause, base cases and recursive cases, and when recursion suits a problem.

## Learning objectives

- Declare a function `recursive`, with a `result` clause, so that it can call itself.
- Write a base case and a recursive case for a function defined in terms of a smaller version of itself.
- Write a base case that covers more than one input, since a recursion that steps by 2 can end at `0` or at `1`.
- Build a sum recursively, here an approximation of π, calling other functions for each term.

## Out of scope

- Recursive subroutines, mutual recursion, several recursive calls, tail calls and the call stack, and shared local variables with a starting value, which are in `about.md` only.
- Larger integer kinds, from the `kinds` concept, which would allow larger factorials.
- Checking that a solution recurses: the tests see only results, so a loop passes too.

## Concepts

- `recursion`: the `recursive` keyword, the `result` clause, base cases, and recursion versus loops.

## Prerequisites

- `loops`: and through it `conditionals`, for choosing between the cases, and `numbers`, for `double precision` and `dble`.

## Notes for maintainers

- Adapted from `elm/pipers-pie`.
  - Elm asks for tail recursion; Fortran does not guarantee to optimize tail calls, so the instructions ask only for recursion.
  - Default integers overflow above `12!` and `19!!`, so the tests stop there, and `pipers_pi` is tested up to a `limit` of `9`, whose last term needs `19!!`.
- The stub declares each function without `recursive` or a `result` clause, since adding them is part of what the exercise teaches.
  The instructions say so.
- The expected values of `pipers_pi` come from summing the terms in double precision; the harness compares `double precision` values with an absolute tolerance of 1e-8, so the order of the additions does not matter.
