# About

[Linear algebra][wiki-linear-algebra] is the mathematics of vectors and matrices.
It is at the heart of physics, engineering, graphics and machine learning, and it is what Fortran was designed for: the language has built-in functions for its most common operations.

This concept covers only the basics, but be warned: it is, inevitably, quite a mathematical concept.

## Vectors

In linear algebra, a [vector][wiki-vector] is a list of numbers, such as the coordinates of a point, or a direction with a length.
In Fortran, a vector is an array of one dimension, from the [Arrays concept][concept-arrays], usually of `double precision`:

```fortran
double precision :: u(3), v(3)

u = [1d0, 2d0, 3d0]
v = [4d0, 5d0, 6d0]
```

Adding two vectors, or multiplying one by a number, is a whole-array operation, from the [Array Operations concept][concept-array-operations]:

```fortran
u + v      ! => [5d0, 7d0, 9d0]
2 * u      ! => [2d0, 4d0, 6d0]
```

## The dot product: `dot_product`

The [dot product][wiki-dot-product] of two vectors multiplies them element by element, and adds up the results.
[`dot_product`][ref-gfortran-dot-product] computes it:

```fortran
dot_product(u, v)    ! => 32d0, which is 1*4 + 2*5 + 3*6
sum(u * v)           ! => 32d0, the same
```

The two vectors must have the same size.
When the compiler can see both sizes, a difference is a compile error.
Otherwise, nothing stops the program, and the result is wrong.

The dot product of two directions tells how closely they point the same way.
It is 0 when they are at right angles:

```fortran
dot_product([1d0, 0d0], [0d0, 1d0])   ! => 0d0
```

For vectors of length 1, it is the cosine of the angle between them: 1 when they point the same way, and -1 when they point in opposite directions.

## Length: `norm2`

The length of a vector, its *Euclidean norm*, is the square root of the dot product of the vector with itself.
[`norm2`][ref-gfortran-norm2], new in Fortran 2008, computes it directly:

```fortran
norm2([3d0, 4d0])               ! => 5d0
sqrt(dot_product(u, u))         ! => 3.7416573867739413d0
norm2(u)                        ! => 3.7416573867739409d0
```

The last two differ in the last digit: GFortran's `norm2` scales the elements to avoid overflow, so its rounding can differ slightly.

Dividing a vector by its length gives a *unit vector*, of length 1, pointing the same way.
This is called *normalizing* the vector:

```fortran
[3d0, 4d0] / norm2([3d0, 4d0])   ! => [0.6d0, 0.8d0]
```

Like `sum`, `norm2` takes a `dim` argument, from the [Multi-dimensional Arrays concept][concept-multi-dimensional-arrays].
`norm2(m, dim=1)` gives the length of each column of a matrix `m`.

## Matrix multiplication: `matmul`

Multiplying with `*` works element by element, so `a * b` is not the matrix product.
[`matmul`][ref-gfortran-matmul] gives the [matrix product][wiki-matrix-multiplication]: each element of the result is the dot product of a row of the first matrix and a column of the second.

```fortran
a = reshape([1d0, 2d0, 3d0, 4d0, 5d0, 6d0], [2, 3], order=[2, 1])
! a => 1  2  3
!      4  5  6

matmul(a, transpose(a))
! => 14  32
!    32  77
```

The number of columns of the first matrix must equal the number of rows of the second.
A matrix of shape `[2, 3]` times one of shape `[3, 2]` gives one of shape `[2, 2]`.
When the compiler can see both shapes, a mismatch is a compile error; otherwise GFortran stops the program with an error such as `Incorrect extent in argument B in MATMUL intrinsic`.

Order matters: `matmul(a, b)` and `matmul(b, a)` are usually different, and may not both be allowed.

`matmul` also multiplies a matrix by a vector, treating the vector as a column, or a vector by a matrix, treating it as a row.
Either way, the result is a vector:

```fortran
matmul(a, [1d0, 0d0, 1d0])   ! => [4d0, 10d0]
matmul([1d0, 1d0], a)        ! => [5d0, 7d0, 9d0]
```

Fortran makes no difference between a row vector and a column vector: both are arrays of one dimension.

`matmul` and `dot_product` work on integers and other numeric types as well as `double precision`.

## Transposing

[`transpose`][ref-gfortran-transpose], from the [Multi-dimensional Arrays concept][concept-multi-dimensional-arrays], swaps the rows and the columns of a matrix.
It often appears with `matmul`: `matmul(transpose(a), a)` is always a square matrix.

## Rotation matrices

Multiplying a vector by a matrix *transforms* it: it can stretch, reflect or rotate it.
The [rotation matrix][wiki-rotation-matrix] for an angle θ turns a vector in the plane by θ, counterclockwise:

```text
cos θ   -sin θ
sin θ    cos θ
```

Fortran's [`sin`][ref-gfortran-sin] and [`cos`][ref-gfortran-cos] take an angle in radians, not degrees.
Fortran has no built-in constant for π, but [`acos`][ref-gfortran-acos], the inverse cosine, gives it to full precision:

```fortran
double precision, parameter :: pi = acos(-1d0)   ! => 3.1415926535897931d0
```

To turn `[1, 0]` by 90 degrees, which is π/2 radians:

```fortran
theta = pi / 2
r = reshape([cos(theta), -sin(theta), &
             sin(theta),  cos(theta)], [2, 2], order=[2, 1])

matmul(r, [1d0, 0d0])   ! => [6.123233995736766d-17, 1d0]
```

The exact answer is `[0, 1]`, but `cos(pi / 2)` is not exactly 0, since `pi` is not exactly π.

A matrix whose columns are vectors rotates all of them at once: `matmul(r, m)` rotates every column of `m`.

## Comparing results

Results of floating-point calculations are rarely exact, as the [Numbers concept][concept-numbers] explains.
So compare them with a tolerance, not with `==`:

```fortran
p = matmul(r, [1d0, 0d0])
all(abs(p - [0d0, 1d0]) < 1d-12)   ! => .true.
```

`abs(p - q)` works element by element, and `all`, from the [Array Operations concept][concept-array-operations], checks that every element is close.

## Moving a set of points

To move every column of a matrix by the same vector, `spread` from the [Multi-dimensional Arrays concept][concept-multi-dimensional-arrays] repeats the vector as each column:

```fortran
a + spread([10d0, 20d0], dim=2, ncopies=3)
! => 11  12  13
!    24  25  26
```

## What Fortran does not have

- There is no built-in [cross product][wiki-cross-product], but it is a short expression:

  ```fortran
  w = [u(2) * v(3) - u(3) * v(2), &
       u(3) * v(1) - u(1) * v(3), &
       u(1) * v(2) - u(2) * v(1)]
  ! => [-3d0, 6d0, -3d0] for the u and v above
  ```

- There are no built-in functions to invert a matrix, solve equations or find eigenvalues.
  Programs call libraries for those, such as [LAPACK][web-lapack], which is itself written in Fortran.

## Further reading

The Fortran-lang site lists the [transformational functions][ref-fortran-transform], including `matmul` and `dot_product`, and the [mathematical functions][ref-fortran-math], including `norm2`, `sin` and `cos`.

[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
[concept-multi-dimensional-arrays]: https://exercism.org/tracks/fortran/concepts/multi-dimensional-arrays
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[ref-fortran-math]: https://fortran-lang.org/learn/intrinsics/math/
[ref-fortran-transform]: https://fortran-lang.org/learn/intrinsics/transform/
[ref-gfortran-acos]: https://gcc.gnu.org/onlinedocs/gfortran/ACOS.html
[ref-gfortran-cos]: https://gcc.gnu.org/onlinedocs/gfortran/COS.html
[ref-gfortran-dot-product]: https://gcc.gnu.org/onlinedocs/gfortran/DOT_005fPRODUCT.html
[ref-gfortran-matmul]: https://gcc.gnu.org/onlinedocs/gfortran/MATMUL.html
[ref-gfortran-norm2]: https://gcc.gnu.org/onlinedocs/gfortran/NORM2.html
[ref-gfortran-sin]: https://gcc.gnu.org/onlinedocs/gfortran/SIN.html
[ref-gfortran-transpose]: https://gcc.gnu.org/onlinedocs/gfortran/TRANSPOSE.html
[web-lapack]: https://www.netlib.org/lapack/
[wiki-cross-product]: https://en.wikipedia.org/wiki/Cross_product
[wiki-dot-product]: https://en.wikipedia.org/wiki/Dot_product
[wiki-linear-algebra]: https://en.wikipedia.org/wiki/Linear_algebra
[wiki-matrix-multiplication]: https://en.wikipedia.org/wiki/Matrix_multiplication
[wiki-rotation-matrix]: https://en.wikipedia.org/wiki/Rotation_matrix
[wiki-vector]: https://en.wikipedia.org/wiki/Euclidean_vector
