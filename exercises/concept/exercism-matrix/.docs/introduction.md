# Introduction

## Multi-dimensional Arrays

An array of two dimensions, a *matrix*, has rows and columns.
It is declared with the size of each dimension, and its elements are indexed by two numbers, the row and then the column, both counted from 1:

```fortran
integer :: m(2, 3)      ! 2 rows and 3 columns

m(2, 3) = 0             ! the element in the last row and the last column
```

### Making a matrix: `reshape`

An array constructor always makes an array of one dimension.
`reshape` arranges its elements into a given shape.
Fortran stores a matrix column by column, so by default `reshape` fills the first column, then the second, and so on.
To fill the matrix row by row, as the values are usually written, give it `order=[2, 1]`:

```fortran
m = reshape([1, 2, 3, 4, 5, 6], [2, 3])
! m => 1  3  5
!      2  4  6

m = reshape([1, 2, 3, 4, 5, 6], [2, 3], order=[2, 1])
! m => 1  2  3
!      4  5  6
```

Each matrix is shown here as its rows, one below the other.
The rest of this introduction uses the second `m`.

### Shape and size

`shape` gives the size of each dimension, and `size` with `dim` gives the size of one of them:

```fortran
shape(m)          ! => [2, 3]
size(m, dim=1)    ! => 2, the number of rows
size(m, dim=2)    ! => 3, the number of columns
```

### Rows, columns and other sections

A colon alone in place of an index means the whole of that dimension:

```fortran
m(2, :)       ! => [4, 5, 6], the second row
m(:, 2)       ! => [2, 5], the second column
```

A range in both dimensions gives a section that is itself a matrix, here of 2 rows and 2 columns:

```fortran
m(1:2, 2:3)
! => 2  3
!    5  6
```

The ranges can run backwards, as in the [Arrays concept][concept-arrays]:

```fortran
m(2:1:-1, :)
! => 4  5  6
!    1  2  3
```

A section can be assigned to, with a single value or with an array of the same shape:

```fortran
integer :: big(3, 4)

big = 0
big(1:2, 1:3) = m       ! copies m into a corner of big
big(3, :) = 9           ! sets the whole last row to 9
! big => 1  2  3  0
!        4  5  6  0
!        9  9  9  9
```

### Whole-matrix operations and reductions

Arithmetic and comparisons work element by element on a matrix, as in the [Array Operations concept][concept-array-operations].
A reduction such as `sum`, `count` or `maxval` with a `dim` argument works along one dimension, and gives an array of results.
`dim=1` works *down* the rows, so it gives one result for each column, and `dim=2` works *across* the columns, giving one result for each row:

```fortran
sum(m, dim=1)           ! => [5, 7, 9], one result for each column
sum(m, dim=2)           ! => [6, 15], one result for each row
```

### `transpose` and `spread`

`transpose` swaps the rows and the columns of a matrix, so that a matrix of shape `[2, 3]` becomes one of shape `[3, 2]`:

```fortran
transpose(m)
! => 1  4
!    2  5
!    3  6
```

`spread(source, dim, ncopies)` makes a matrix from copies of an array: with `dim=1`, each copy is a row.

```fortran
spread([7, 8, 9], dim=1, ncopies=2)
! => 7  8  9
!    7  8  9
```

### Matrices as arguments and results

A matrix argument is declared with a colon for each dimension, `(:, :)`.
A function can return a matrix whose shape comes from its arguments.
The argument's name can be left out of `size(m, dim=1)`, as `size(m, 1)`:

```fortran
function doubled(m) result(r)
  integer, intent(in) :: m(:, :)
  integer :: r(size(m, 1), size(m, 2))

  r = 2 * m
end function doubled
```

[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
