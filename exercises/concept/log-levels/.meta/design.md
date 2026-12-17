# Design

## Goal

Teach the `strings` concept: Fortran's `character` type, and the built-in functions that work on strings.

## Learning objectives

- Take a string argument of any length with `character(len=*)`.
- Return a string of exactly the right length, through a `character(len=:), allocatable` result named with the `result` clause.
- Find a position in a string with `index`.
- Take substrings, with and without an end position.
- Remove blanks at both ends with `trim(adjustl(...))`.
- Join strings with `//`.

## Out of scope

- Declaring fixed-length strings, which the introduction explains, but no task needs; and `len_trim`, which is in `about.md` only.
- Comparing strings, and `adjustr`, `repeat`, `llt` and the other functions in `about.md` only.
- Changing case, which belongs to the `characters` concept: unlike the Julia exercise, `log_level` returns the level in capitals, as it appears in the line.
- Tabs, carriage returns and newlines, which belong to the `characters` concept: unlike the Julia exercise, the lines contain only blanks.
- Writing numbers into strings, which belongs to the `string-formatting` concept.

## Concepts

- `strings`: `character` values with assumed and deferred length, substrings, `//`, and `len`, `trim`, `adjustl` and `index`.

## Prerequisites

- `conditionals`, and through it `numbers`, `booleans` and `basics`.
  No task needs `if`; `conditionals` is a prerequisite because `strings` follows it in the syllabus, and `about.md` compares strings with its operators.

## Notes for maintainers

- The stub declares each function with its deferred-length result, since the result's declaration is part of the interface the tests rely on, and the introduction shows the pattern.
  Each placeholder returns an empty string, which no test expects, so every test fails on the stub.
- `assert_equal` compares strings with `==`, which ignores trailing blanks, so some tests check `len` of the result too.
  A solution that leaves blanks at the end of `message`, or returns a fixed-length result, fails them.
- The test with `Time taken: 3 seconds` catches a solution that searches for the last colon rather than the first.
- The tests come from `julia/log-levels`, with the log levels in capitals, the tabs and carriage returns replaced by blanks, and the instructions' examples added.
