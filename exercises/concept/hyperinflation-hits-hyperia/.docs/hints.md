# Hints

## General

- Check whether a product is too big *before* multiplying: an integer product that is too big wraps around, and may even look like a reasonable number.
- `huge` gives the largest value of the kind of its argument.
- A `write` statement into a `character` buffer turns a number into text, as in the [String Formatting concept][concept-string-formatting]; remember to `trim` the result.

## 1. Print bank note denominations

- If `a * b` is greater than `huge(a)`, then `a` is greater than `huge(a) / b`, and dividing cannot overflow.
- The `i0` edit descriptor writes an integer of any kind with no blanks.
- The largest `int64` has 19 digits, so a buffer of 20 characters is enough.

## 2. Display GDP for Hyperia

- The same check works for reals.
- The `f0.2` edit descriptor writes a real with two digits after the decimal point, and no blanks.
- A `real32` product can have up to 39 digits before the decimal point, so make the buffer long enough.

## 3. Choose a kind for salaries

- `selected_real_kind` returns the kind of the smallest real with the digits and range you ask for.
- `precision` and `range` show what a kind gives you.

## 4. Display the Chief Economist's salary

- This is task 2 again, with another kind, and another message.
- The product can have far more digits than in task 2, so it needs a much longer buffer.
- The `salary` argument tells `huge` which kind to describe.

[concept-string-formatting]: https://exercism.org/tracks/fortran/concepts/string-formatting
