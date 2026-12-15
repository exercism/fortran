# Hints

## General

- The `interface` blocks of tasks 1 to 6 are already written: each one tells the compiler which function to call for an operator, so that `a + b` calls `add_amounts(a, b)`.
- Each function receives the operands as ordinary arguments: the left operand first, then the right one.
- `%` picks out a component, as in the [Derived Types concept][concept-derived-types], and the structure constructor `currency_amount(cents, currency)` builds the result.

## 1. Test currency amounts for equality

- Two amounts are equal only if both of their components are, so combine two comparisons with `.and.`, from the [Booleans concept][concept-booleans].
- Once `==` works for amounts, `amounts_differ` can use it, together with `.not.`.

## 2. Compare currency amounts

- Comparing the cents is not enough: the comparison must also be `.false.` when the currencies differ.
- `a > b` is the same as `b < a`, so one function can use the other.

## 3. Add and subtract currency amounts

- Add or subtract the cents, and give the result the currency of the first amount.

## 4. Multiply currency amounts

- An `integer` multiplied by a `double precision` number gives a `double precision` result, as the [Numbers concept][concept-numbers] explains.
- The `nint` function, from the [Numbers concept][concept-numbers], rounds to the nearest integer, with halves away from zero.
- `factor * amount` gives the same result as `amount * factor`, so one function can use the other.

## 5. Convert a currency amount to a number

- The procedure behind `=` is a subroutine: its first argument is the variable on the left of `=`, and the second is the value on the right.
- Dividing an integer by the integer `100` would drop the fraction: divide by a `double precision` number instead, as the [Numbers concept][concept-numbers] shows.

## 6. Exchange currencies

- Compare the currency of the amount with the currency asked for, using an `if` block from the [Conditionals concept][concept-conditionals].
- When the result is in US Dollars, make one of the two numbers `double precision` before dividing, for example with `dble`, or the division drops the fraction before `nint` can round it.

## 7. Check if a price is affordable

- The `interface` blocks of `<` and `>` show the form that yours needs, and `amount_less` shows the form of its function.
- The operators that you have already written can do the comparison.
- Take care with `.not. (a > b)`: what does it give for amounts in different currencies?

[concept-booleans]: https://exercism.org/tracks/fortran/concepts/booleans
[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[concept-derived-types]: https://exercism.org/tracks/fortran/concepts/derived-types
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
