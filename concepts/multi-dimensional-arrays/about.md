# About

An array can have more than one dimension.
An array of two dimensions, a *matrix*, has rows and columns, and its elements are indexed by two numbers: the row, then the column.
Fortran 2008 allows up to 15 dimensions (earlier standards allowed 7), but this concept uses matrices, which are by far the most common.

## Declaring a matrix

A matrix is declared with the size of each dimension, separated by a comma:

```fortran
integer :: m(2, 3)              ! 2 rows and 3 columns
double precision :: grid(10, 10)
```

The number of dimensions is the array's *rank*: `m` has rank 2.
Its *shape* is the list of its sizes, here `[2, 3]`.

## Indexing

`m(i, j)` is the element in row `i` and column `j`, both counted from 1:

```fortran
m(2, 3)     ! the element in the last row and the last column
```

As with the arrays of the [Arrays concept][concept-arrays], indexes are not checked while the program runs, unless the compiler is asked to.

## Making a matrix: `reshape`

An array constructor, such as `[1, 2, 3]`, always makes an array of one dimension, so it cannot be assigned to a matrix directly: `m = [1, 2, 3, 4, 5, 6]` is a compile error.
[`reshape`][ref-gfortran-reshape] arranges the elements of an array into a given shape:

```fortran
m = reshape([1, 2, 3, 4, 5, 6], [2, 3])
! m => 1  3  5
!      2  4  6
```

Each matrix is shown here as its rows, one below the other.

### Column-major order

Notice that `reshape` filled the *columns* first: `1, 2` went down the first column, then `3, 4` down the second.
Fortran stores a matrix in [column-major order][wiki-column-major]: the elements of the first column, then those of the second, and so on.
This differs from C, and from NumPy arrays in Python by default, which store a matrix row by row.

To fill a matrix row by row, which is easier to read when the values are written out, give `reshape` the argument `order=[2, 1]`:

```fortran
m = reshape([1, 2, 3, 4, 5, 6], [2, 3], order=[2, 1])
! m => 1  2  3
!      4  5  6
```

Column-major order also shows when a whole matrix is printed, or turned back into a list of elements:

```fortran
print *, m     ! prints 1 4 2 5 3 6
```

The number of elements given to `reshape` must be at least the size of the shape.
GFortran reports a compile error when it can see both sizes; otherwise, too few elements are a bug that it cannot catch.

## Shape and size

[`shape`][ref-gfortran-shape] gives the shape as an array, and `size` gives the total number of elements, or, with `dim`, the size of one dimension:

```fortran
shape(m)          ! => [2, 3]
size(m)           ! => 6
size(m, dim=1)    ! => 2, the number of rows
size(m, dim=2)    ! => 3, the number of columns
```

`size(m, 1)` is the same as `size(m, dim=1)`.

## Rows, columns and other sections

A colon alone in place of an index means "the whole of that dimension", so it picks out a row or a column:

```fortran
m = reshape([1, 2, 3, 4, 5, 6], [2, 3], order=[2, 1])
m(2, :)      ! => [4, 5, 6], the second row
m(:, 2)      ! => [2, 5], the second column
m(1, 2:3)    ! => [2, 3], part of the first row
```

Each of these sections has one dimension.
A section with a range in both dimensions, such as `m(1:2, 2:3)`, is itself a matrix.

Sections can be assigned to, as in the [Arrays concept][concept-arrays], and can run backwards:

```fortran
m(2:1:-1, :)                 ! the rows of m in reverse order
! => 4  5  6
!    1  2  3

m(2, :) = 0                  ! sets the whole second row to 0
m(:, 1) = [7, 8]             ! sets the first column
! m => 7  2  3
!      8  0  0
```

## Whole-matrix operations

Arithmetic, comparisons and elemental functions work element by element on matrices of the same shape, exactly as for arrays of one dimension, from the [Array Operations concept][concept-array-operations]:

```fortran
m * m           ! each element squared
m > 2           ! a logical matrix of the same shape
```

`m * m` is not the product of two matrices.
The [Linear Algebra concept][concept-linear-algebra] covers `matmul`, which is.

## Reductions along a dimension

Without `dim`, a reduction such as `sum` works on every element.
With `dim`, it works along one dimension, and gives an array of the results:

```fortran
m = reshape([1, 2, 3, 4, 5, 6], [2, 3], order=[2, 1])
sum(m)            ! => 21
sum(m, dim=1)     ! => [5, 7, 9], the sum of each column
sum(m, dim=2)     ! => [6, 15], the sum of each row
count(m > 2, dim=2)   ! => [1, 3], for each row
maxval(m, dim=1)  ! => [4, 5, 6], for each column
```

`dim=1` works *down* the rows, so it gives one result for each column, and `dim=2` works *across* the columns, giving one result for each row.

Without `dim`, `maxloc` and `minloc` give the position of the largest or smallest element as an array of two indexes, the row and the column:

```fortran
maxloc(m)         ! => [2, 3]
```

## Transposing: `transpose`

[`transpose`][ref-gfortran-transpose] swaps the rows and the columns of a matrix:

```fortran
transpose(m)
! => 1  4
!    2  5
!    3  6
```

A matrix of shape `[2, 3]` becomes one of shape `[3, 2]`.

## Repeating an array: `spread`

[`spread(source, dim, ncopies)`][ref-gfortran-spread] makes `ncopies` copies of an array along a new dimension.
With `dim=1`, each copy is a row; with `dim=2`, each copy is a column:

```fortran
spread([1, 2, 3], dim=1, ncopies=2)
! => 1  2  3
!    1  2  3

spread([1, 2], dim=2, ncopies=3)
! => 1  1  1
!    2  2  2
```

`spread` is useful for combining a row or column of values with every row or column of a matrix:

```fortran
m + spread([10, 20], dim=2, ncopies=size(m, 2))
! => 11  12  13
!    24  25  26: adds 10 to the first row, and 20 to the second
```

## Matrices as arguments and results

A matrix dummy argument is assumed-shape with a colon for each dimension, `(:, :)`, and a function can return a matrix whose shape comes from its arguments:

```fortran
function doubled(m) result(r)
  integer, intent(in) :: m(:, :)
  integer :: r(size(m, 1), size(m, 2))

  r = 2 * m
end function doubled
```

## Looping over a matrix

When a loop is needed, nest one loop inside another.
Since a matrix is stored column by column, the fastest order puts the row index in the inner loop, so that the loop moves through memory one element at a time:

```fortran
total = 0
do j = 1, size(m, 2)          ! each column
  do i = 1, size(m, 1)        ! each row, in the inner loop
    total = total + m(i, j)
  end do
end do
```

This is the opposite of the usual advice in C and Java, where the inner loop should run along a row.
The loop gives the same result in either order, but for large matrices the column-by-column order can be much faster.

## Further reading

The Fortran-lang site has a page on [multidimensional arrays][ref-fortran-multidim], with more about column-major order and performance.

[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
[concept-linear-algebra]: https://exercism.org/tracks/fortran/concepts/linear-algebra
[ref-fortran-multidim]: https://fortran-lang.org/learn/best_practices/multidim_arrays/
[ref-gfortran-reshape]: https://gcc.gnu.org/onlinedocs/gfortran/RESHAPE.html
[ref-gfortran-shape]: https://gcc.gnu.org/onlinedocs/gfortran/SHAPE.html
[ref-gfortran-spread]: https://gcc.gnu.org/onlinedocs/gfortran/SPREAD.html
[ref-gfortran-transpose]: https://gcc.gnu.org/onlinedocs/gfortran/TRANSPOSE.html
[wiki-column-major]: https://en.wikipedia.org/wiki/Row-_and_column-major_order
