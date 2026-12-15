# Design

## Goal

Teach the `select-case` concept: choosing a block with `select case`.

## Learning objectives

- Write a `select case` on a string, with one value per `case`.
- List several values in one `case`.
- Use `case default` for values not listed.
- Write a `select case` on an integer, with ranges such as `(17:20)` and `(:11)`.
- Combine `select case` with `if`, where a choice also depends on another value.

## Out of scope

- `select case` on a `logical`, and ranges of characters: `about.md` shows them, but no task needs them.
- Named `select case` constructs, which are in `about.md` only.

## Concepts

- `select-case`: `select case` on integers and strings, with lists and ranges of values, and `case default`.

## Prerequisites

- `loops`, and through it `strings`, for `character(len=*)` arguments and string literals, `conditionals`, for the `if` inside a `case`, `numbers`, `booleans` and `basics`.
  No task needs a loop; `loops` is a prerequisite only because of the order of the syllabus.

## Notes for maintainers

- Adapted from `r/blackjack`, with the same two tasks and the same tests, plus the instructions' example `first_turn("ace", "ace", "jack")`, and `first_turn("ace", "king", "ten")`, since no R test has the dealer showing a ten.
- `first_turn` returns a single `character`, a string of length 1, so it needs no deferred-length result.
- The stub's placeholders, `-1` and `"?"`, are never expected, so every test fails on the stub.
