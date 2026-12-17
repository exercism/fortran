# Hints

## General

- The Fortran-lang website has a section on [arithmetic expressions][ref-fortran-expressions].
- The GNU Fortran manual describes every [intrinsic procedure][ref-gfortran-intrinsics], such as `floor` and `mod`.
- Each function can call the functions you have already written, as in the [Basics concept][concept-basics].

## 1. Estimate the value after an exchange

- How many units of the foreign currency does your budget buy, if each one costs `exchange_rate`?

## 2. Calculate the money left after an exchange

- Take the exchanged amount away from the budget.

## 3. Calculate the value of bills

- Each bill is worth `denomination`.

## 4. Calculate the number of bills

- Dividing a `double precision` by an `integer` gives a `double precision`.
- One of the conversion functions rounds a `double precision` down to an `integer`.

## 5. Calculate the leftover after exchanging into bills

- The leftover is the remainder after dividing `amount` by `denomination`.
- [`mod`][ref-gfortran-mod] needs both its arguments to have the same type, so convert the `integer` first.

## 6. Calculate the value after an exchange, with the fee

- Work in steps, and store each result in a variable of its own.
- Work out the exchange rate including the fee first.
- `spread` is an `integer`: watch out for integer division when you turn it into a fraction.
- Then use the functions from tasks 1, 3 and 4.

[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[ref-fortran-expressions]: https://fortran-lang.org/learn/quickstart/variables/#expressions
[ref-gfortran-intrinsics]: https://gcc.gnu.org/onlinedocs/gfortran/Intrinsic-Procedures.html
[ref-gfortran-mod]: https://gcc.gnu.org/onlinedocs/gfortran/MOD.html
