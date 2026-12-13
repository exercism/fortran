# Hints

## General

- Each matrix is indexed by the row, then the column, both counted from 1.
- The shape of every result is already declared in `exercism_matrix.f90`.
- The Fortran-lang site has a page on [multidimensional arrays][ref-fortran-multidim].

## 1. Define the Exercism logo matrix

- `reshape` arranges a list of values into a matrix of a given shape.
- Fortran fills a matrix column by column, but the instructions give the logo row by row: `reshape` has an argument that changes the order.
- As in the [Basics concept][concept-basics], a long statement can continue over several lines, with an `&` at the end of each line but the last.

## 2. Make the logo frown

- Start from a copy of the logo, as in the [Arrays concept][concept-arrays].
- A section such as `m(2:4, :)` picks out whole rows, and its range can run backwards.

## 3. Put together a sticker wall

- Each sticker goes into a section of the result, with a range of rows and a range of columns.
- `frown` from task 2 gives the frowning logo.
- `size` with `dim` gives the number of rows or columns of the logo, which helps to work out where each sticker goes.

## 4. Change dots to column pixel counts

- `count` with `dim=1` counts the dots in each column, as an array with one count for each column.
- `spread` turns that array into a matrix of the same shape as `dots`, with the counts repeated in every row.
- Since every dot is `1` and the background is `0`, multiplying element by element keeps the counts only where there is a dot.

## 5. Lay the logo on its side

- One built-in function swaps the rows and the columns of a matrix.

[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[ref-fortran-multidim]: https://fortran-lang.org/learn/best_practices/multidim_arrays/
