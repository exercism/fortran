# Introduction

## Linear Algebra

Linear algebra is the mathematics of vectors and matrices, and Fortran has built-in functions for its most common operations.

### Vectors

A vector, such as a point or a direction in the plane, is an array of one dimension, usually of `double precision`.
Adding vectors, or multiplying one by a number, works element by element, as in the [Array Operations concept][concept-array-operations]:

```fortran
double precision :: u(2), v(2)

u = [3d0, 4d0]
v = [1d0, 2d0]
u + v      ! => [4d0, 6d0]
2 * u      ! => [6d0, 8d0]
```

### `dot_product` and `norm2`

`dot_product` multiplies two vectors of the same size element by element, and adds up the results:

```fortran
dot_product(u, v)    ! => 11d0, which is 3*1 + 4*2
```

The dot product of two vectors of length 1 is 1 when they point the same way, 0 when they are at right angles, and -1 when they point in opposite directions.

`norm2` gives the length of a vector, the square root of the sum of the squares of its elements.
Dividing a vector by its length gives a vector of length 1 that points the same way, which is called *normalizing* the vector:

```fortran
norm2(u)        ! => 5d0
u / norm2(u)    ! => [0.6d0, 0.8d0]
```

Like `sum`, `norm2` takes a `dim` argument, so `norm2(m, dim=1)` gives the length of each column of a matrix `m`.

### Matrix multiplication: `matmul`

`a * b` multiplies two matrices element by element, which is not the matrix product.
`matmul(a, b)` is: each element of the result is the dot product of a row of `a` and a column of `b`.
So the number of columns of `a` must equal the number of rows of `b`, and the result has the rows of `a` and the columns of `b`:

```fortran
double precision :: a(2, 2), b(2, 3)

a = reshape([1d0, 2d0, &
             3d0, 4d0], [2, 2], order=[2, 1])
b = reshape([5d0, 6d0, 7d0, &
             8d0, 9d0, 0d0], [2, 3], order=[2, 1])

matmul(a, b)
! => 21  24   7
!    47  54  21
```

`matmul` also multiplies a matrix by a vector, which it treats as a column:

```fortran
matmul(a, [1d0, 1d0])    ! => [3d0, 7d0]
```

When the columns of a matrix `m` are vectors, `matmul(a, m)` multiplies all of them by `a` at once.

### Rotation

Multiplying by a *rotation matrix* turns vectors in the plane around the origin.
This matrix turns them counterclockwise by an angle θ:

```text
cos θ   -sin θ
sin θ    cos θ
```

`sin` and `cos` take the angle in *radians*: a full turn is 2π radians, and a right angle is π/2.
Fortran has no constant for π, but `acos`, the inverse cosine, gives it, since the angle whose cosine is -1 is π.
A `parameter` constant can be computed by such a built-in function:

```fortran
double precision, parameter :: pi = acos(-1d0)   ! => 3.1415926535897931d0

sin(pi / 2)    ! => 1d0
cos(pi / 2)    ! => 6.123233995736766d-17, not exactly 0
```

### Comparing results

As the [Numbers concept][concept-numbers] explains, the results of calculations with `double precision` are rarely exact, as `cos(pi / 2)` shows.
So compare them with a tolerance, rather than with `==`:

```fortran
abs(cos(pi / 2) - 0d0) < 1d-9    ! => .true.
```

[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
