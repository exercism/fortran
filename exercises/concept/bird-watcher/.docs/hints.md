# Hints

## General

- Most tasks can be solved in a single line, with whole-array arithmetic, a comparison, or a built-in function such as `sum` or `count`.
- The GNU Fortran manual describes each built-in function, such as [`sum`][ref-gfortran-sum] and [`maxloc`][ref-gfortran-maxloc].

## 1. Check how many birds visited today

- Today's count is the last element, and `size` gives its position, as in the [Arrays concept][concept-arrays].

## 2. Increment today's count

- `birds_per_day` has `intent(in)`, so it cannot be changed: copy it into the result first, as in the [Arrays concept][concept-arrays].
- Then add 1 to the last element of the copy.

## 3. Check if there was a day with no visiting birds

- Comparing an array with a number gives an array of logicals, one for each day.
- One built-in function says whether any element of a logical array is `.true.`.

## 4. Calculate the number of visiting birds for the first number of days

- A section, from the [Arrays concept][concept-arrays], can pick out the first days.
- A reduction can take a section as its argument.

## 5. Calculate the number of busy days

- A comparison gives an array of logicals, one for each day, which is `.true.` for each busy day.
- One built-in function counts the `.true.` elements of a logical array.

## 6. Find the busiest day

- `maxval` gives the largest count, but this task needs its position.
- Remember the argument that makes the function return a single `integer`, rather than an array.

## 7. Calculate averages by day of the week

- Adding two arrays of the same size adds their elements in pairs.
- Dividing an `integer` array by an `integer` drops the fractional parts, so divide by a `double precision` number instead, as in the [Numbers concept][concept-numbers].

[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[ref-gfortran-maxloc]: https://gcc.gnu.org/onlinedocs/gfortran/MAXLOC.html
[ref-gfortran-sum]: https://gcc.gnu.org/onlinedocs/gfortran/SUM.html
