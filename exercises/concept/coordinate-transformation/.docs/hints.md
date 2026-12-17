# Hints

## General

- Each elemental function is written for scalars: inside an elemental function, every argument is a single number.
- Calling an elemental function with arrays applies it to each element, so there is no need for a loop.
- The Fortran-lang site has a page on [element-wise operations on arrays][ref-fortran-element-operations].

## 1. Scale a coordinate

- Scaling is multiplication.

## 2. Translate a coordinate

- Translating is addition.

## 3. Transform a coordinate

- An elemental function may call other elemental functions, such as the two from tasks 1 and 2.
- The result of translating is what gets scaled.

## 4. Measure the distance between two points

- Subtracting one array from another works element by element, as in the [Array Operations concept][concept-array-operations].
- `**` raises every element of an array to a power, `sum` adds them up, and `sqrt` takes the square root, as in the [Numbers concept][concept-numbers].

## 5. Wrap longitudes

- The introduction shows the first line of an elemental function, with its prefix and type.
- Inside `wrap_longitude`, the longitude is a single number, so an `if` construct, from the [Conditionals concept][concept-conditionals], can choose between the three cases.
  An `if` cannot do that for a whole array, whose elements may need different cases.
- Assigning the result of an elemental function called on an array fills the whole array result.

[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[ref-fortran-element-operations]: https://fortran-lang.org/learn/best_practices/element_operations/
