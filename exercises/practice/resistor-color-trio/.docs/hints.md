# Hints

## General

- The largest possible value is 99 gigaohms, or 99000000000 ohms, which is too big for a default `integer`.
- One way round this is to use an integer kind with a larger range, such as `int64`, as described in the [Kinds concept][concept-kinds].
  Take care that the calculation itself uses the larger kind, and not just the variable that stores the result.
- Another way is to avoid calculating the full value: the number of zeros is enough to choose the metric prefix.

[concept-kinds]: https://exercism.org/tracks/fortran/concepts/kinds
