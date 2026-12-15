# Hints

## General

- A function that calls itself needs the `recursive` keyword and a `result` clause in its first line, as in the introduction.
- If the compiler reports only `Unclassifiable statement` at the recursive call, check that both are there.
- Each function needs a base case, which returns an answer directly, and a recursive case, which calls the function on a smaller number.
- An `if` block, from the [Conditionals concept][concept-conditionals], chooses between the base case and the recursive case.

## 1. Factorial

- The base case is `0! = 1`.
- For any other `n`, `n!` is `n` times the factorial of `n - 1`.

## 2. Double factorial

- `n!!` is `n` times the double factorial of `n - 2`.
- Stepping down by 2 reaches either `1` or `0`, so the base case must cover both.

## 3. Piper's pi

- The approximation for a `limit` is the approximation for `limit - 1`, plus twice the term for `k = limit`.
- The base case is a `limit` of `0`, whose approximation is given in the instructions.
- The functions of tasks 1 and 2 give the two parts of each term.
- Dividing two integers drops the fraction, so convert them to `double precision` first, for example with `dble`, as in the [Numbers concept][concept-numbers].

[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
