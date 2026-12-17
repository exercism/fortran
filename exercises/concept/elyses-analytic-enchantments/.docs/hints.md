# Hints

## General

- A card is even when the remainder after dividing it by 2 is `0`.
  `mod`, from the [Numbers concept][concept-numbers], works on a whole array at once.
- Each task can be solved in a single line, with one built-in function and, for most tasks, a mask.
- The Fortran-lang site describes [`pack`, `merge`, `findloc` and other array functions][ref-fortran-array-intrinsics].

## 1. Find the position of a card

- One built-in function searches an array for a value, and returns `0` if the value is not there.
- Remember the argument that makes it return a single `integer`, as for `maxloc` in the [Array Operations concept][concept-array-operations].

## 2. Find the position of the first even card

- The same function can search a mask, a `logical` array, for the value `.true.`.

## 3. Pick out the odd cards

- `pack` selects the elements of an array where a mask is `.true.`.
- The result is allocatable, so it takes the size of whatever array is assigned to it, as in the [Allocatable Arrays concept][concept-allocatable-arrays].

## 4. Add up the even cards

- `sum` takes a `mask` argument, which makes it add only some of the elements.

## 5. Make every card even

- `merge` chooses, element by element, between two arrays, or between an array and a single value.
- The `where` statement, on a copy of the stack, is another way.

[concept-allocatable-arrays]: https://exercism.org/tracks/fortran/concepts/allocatable-arrays
[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[ref-fortran-array-intrinsics]: https://fortran-lang.org/learn/intrinsics/array/#pack
