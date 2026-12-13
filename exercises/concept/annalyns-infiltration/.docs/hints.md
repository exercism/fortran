# Hints

## General

- The Fortran-lang website has a section on [logical operators][ref-fortran-logical-operators].
- Each function needs only one statement: assign a logical expression to the function's name, as in the [Basics concept][concept-basics].
- An expression can combine several operators.
  Use parentheses to make clear what goes with what.

## 1. Check if the fast attack option should be shown

- One operator turns `.true.` into `.false.`, and `.false.` into `.true.`.

## 2. Check if the spy option should be shown

- Which operator is true when at least one of its operands is true?
- The same operator can be used twice in one expression.

## 3. Check if the signal prisoner option should be shown

- Two things must both be true: the prisoner is awake, and the archer is not.

## 4. Check if the free prisoner option should be shown

- There are two separate ways to succeed, so start by writing each one as an expression of its own.
- The prisoner can be freed if either way works.
- Parentheses around each way make the expression easier to read and to check.

[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[ref-fortran-logical-operators]: https://fortran-lang.org/learn/quickstart/operators_control_flow/#logical-operators
