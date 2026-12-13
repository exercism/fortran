# Hints

## General

- The Fortran-lang website has a section on [loops][ref-fortran-loops].
- Each function can call the functions you have already written, as in the [Basics concept][concept-basics].

## 1. Calculate the interest rate

- An `if` construct with `else if` blocks, from the [Conditionals concept][concept-conditionals], can choose among the bands.
- Check the boundaries: a balance of exactly `1000.0d0` gets the rate of the higher band.

## 2. Calculate the interest

- `interest_rate` returns a percentage, so divide by 100.

## 3. Calculate the annual balance update

- Add the interest from task 2 to the balance.

## 4. Calculate the balance after some years

- The number of years is known before the loop starts, so a counted `do` loop fits.
- `balance` has `intent(in)`, so start with a copy of it, and update the copy each year.
- A counted loop from `1` to `0` runs zero times.

## 5. Calculate the years before reaching the desired balance

- The number of years is not known in advance, so a `do while` loop fits.
- Count the years in a variable of your own, starting from `0`.

[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[ref-fortran-loops]: https://fortran-lang.org/learn/quickstart/operators_control_flow/#loop-constructs-do
