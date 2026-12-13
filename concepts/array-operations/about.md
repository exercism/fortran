# About

Fortran can work on a whole array at once, without a loop.
Arithmetic and comparisons apply to every element, and built-in functions add up, search and summarize an array in a single call.
This style is called [array programming][wiki-array-programming], and it is one of Fortran's strengths: the code is shorter and clearer than a loop, and often faster.

## Arithmetic on whole arrays

The arithmetic operators from the [Numbers concept][concept-numbers] work element by element on arrays of the same size:

```fortran
integer :: a(5), b(5)

a = [3, 1, 4, 1, 5]
b = [2, 7, 1, 8, 2]

a + b    ! => [5, 8, 5, 9, 7]
a * b    ! => [6, 7, 4, 8, 10]
```

`a * b` multiplies the elements in pairs.
It is not the product of two matrices or vectors: the [Linear Algebra concept][concept-linear-algebra] covers those.

A single value, a *scalar*, combines with every element of an array:

```fortran
a * 2    ! => [6, 2, 8, 2, 10]
10 - a   ! => [7, 9, 6, 9, 5]
```

The usual rules for types still apply to each element.
In particular, dividing an `integer` array by an `integer` drops the fractional parts, and dividing by a `double precision` value gives a `double precision` array:

```fortran
a / 2       ! => [1, 0, 2, 0, 2]
a / 2.0d0   ! => [1.5d0, 0.5d0, 2.0d0, 0.5d0, 2.5d0]
```

The two arrays must have the same size, or *conform*.
GFortran reports `a + [1, 2]` as a compile error when it can see both sizes, but a mismatch that it cannot see is a bug that may give wrong results.

Sections from the [Arrays concept][concept-arrays] are arrays too, so they can take part.
For example, the change from each element to the next is the difference of two overlapping sections:

```fortran
a(2:) - a(:4)   ! => [-2, 3, -3, 4]
```

Many built-in functions, such as `abs`, `sqrt`, `dble` and `max`, also work element by element when given an array:

```fortran
abs([-1, 2, -3])   ! => [1, 2, 3]
dble([1, 2])       ! => [1.0d0, 2.0d0]
```

The [Elemental Procedures concept][concept-elemental-procedures] shows how to write functions of your own that work like this.

## Comparing whole arrays

Comparisons from the [Conditionals concept][concept-conditionals] also work element by element, and give an array of `logical` values:

```fortran
a > 2     ! => [.true., .false., .true., .false., .true.]
a == b    ! => [.false., .false., .false., .false., .false.]
```

So `a == b` does not say whether two arrays are equal.
An `if` needs a single `logical`, so `if (a == b)` is a compile error.
To ask whether two arrays are equal, use `all(a == b)`, described below.

## Reductions

These built-in functions *reduce* an array to a single value:

| Function                             | Result                                           |
| ------------------------------------ | ------------------------------------------------ |
| [`sum(a)`][ref-gfortran-sum]         | the sum of the elements                          |
| [`product(a)`][ref-gfortran-product] | the product of the elements                      |
| [`maxval(a)`][ref-gfortran-maxval]   | the largest element                              |
| [`minval(a)`][ref-gfortran-minval]   | the smallest element                             |
| [`count(m)`][ref-gfortran-count]     | the number of `.true.` elements of a logical `m` |
| [`any(m)`][ref-gfortran-any]         | `.true.` if any element of `m` is `.true.`       |
| [`all(m)`][ref-gfortran-all]         | `.true.` if every element of `m` is `.true.`     |

```fortran
a = [3, 1, 4, 1, 5]

sum(a)            ! => 14
product(a)        ! => 60
maxval(a)         ! => 5
minval(a)         ! => 1
count(a > 2)      ! => 3
any(a == 4)       ! => .true.
all(a > 0)        ! => .true.
```

`count`, `any` and `all` take a `logical` array, which is usually a comparison, as in these examples.

A reduction can take a section, to work on part of an array:

```fortran
sum(a(2:4))   ! => 6
```

### Averages

There is no built-in function for the mean of an array.
Divide the sum by the size, remembering that integer division drops the fractional part:

```fortran
sum(a) / size(a)          ! => 2, by integer division
sum(a) / dble(size(a))    ! => 2.8d0
```

### Empty arrays

Each reduction has a result for an empty array, which makes sense for a sum or a count, but not for the largest or smallest element:

| Function  | Result for an empty array                 |
| --------- | ----------------------------------------- |
| `sum`     | `0`                                       |
| `product` | `1`                                       |
| `count`   | `0`                                       |
| `any`     | `.false.`                                 |
| `all`     | `.true.`                                  |
| `maxval`  | the most negative number of the type      |
| `minval`  | the largest number of the type, `huge(a)` |

Check the size of an array before asking for its largest or smallest element, if it might be empty.

### Overflow

`sum` and `product` of large `integer` values can be too large for a default `integer`, which in GFortran holds values up to `huge(1)`, 2147483647.
Fortran does not report this: the result is simply wrong.
`product` is the usual culprit, since products grow fast.
The [Kinds concept][concept-kinds] shows how to use larger integers.

## Finding positions

[`maxloc`][ref-gfortran-maxloc] and [`minloc`][ref-gfortran-minloc] give the position of the largest or smallest element.
If several elements are equal, they give the first.

They return an *array* of positions, with one element for each dimension of their argument, since they also work on arrays with rows and columns.
For an array of one dimension, the argument `dim=1` makes them return a single `integer` instead:

```fortran
a = [3, 1, 4, 1, 5]

maxloc(a)          ! => [5], an array of one element
maxloc(a, dim=1)   ! => 5
minloc(a, dim=1)   ! => 2, the first of the two 1s
```

Without `dim=1`, assigning the result to an `integer` variable is a compile error.

The argument `back=.true.`, new in Fortran 2008, gives the last position instead of the first:

```fortran
maxloc([1, 5, 5], dim=1, back=.true.)   ! => 3
```

For an empty array, both return `0`.

To find the position of a particular value, rather than the largest or smallest, use `findloc`, from the [Array Masks concept][concept-array-masks].

## Loops or whole arrays?

Most loops over an array can be written as a whole-array expression or a reduction:

```fortran
! a loop
total = 0
do i = 1, size(a)
  if (a(i) > 2) total = total + 1
end do

! the same, on the whole array
total = count(a > 2)
```

Prefer the whole-array form where it is clear.
A loop is still the right tool when each step depends on the one before, or when the work is too complicated for one expression.

The [Array Masks concept][concept-array-masks] goes further, choosing elements with a logical array and the `mask` argument that many of these functions accept.

## Further reading

The Fortran-lang site has a list of the [built-in functions][ref-fortran-intrinsics], with examples.

[concept-array-masks]: https://exercism.org/tracks/fortran/concepts/array-masks
[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[concept-elemental-procedures]: https://exercism.org/tracks/fortran/concepts/elemental-procedures
[concept-kinds]: https://exercism.org/tracks/fortran/concepts/kinds
[concept-linear-algebra]: https://exercism.org/tracks/fortran/concepts/linear-algebra
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[ref-fortran-intrinsics]: https://fortran-lang.org/learn/intrinsics/
[ref-gfortran-all]: https://gcc.gnu.org/onlinedocs/gfortran/ALL.html
[ref-gfortran-any]: https://gcc.gnu.org/onlinedocs/gfortran/ANY.html
[ref-gfortran-count]: https://gcc.gnu.org/onlinedocs/gfortran/COUNT.html
[ref-gfortran-maxloc]: https://gcc.gnu.org/onlinedocs/gfortran/MAXLOC.html
[ref-gfortran-maxval]: https://gcc.gnu.org/onlinedocs/gfortran/MAXVAL.html
[ref-gfortran-minloc]: https://gcc.gnu.org/onlinedocs/gfortran/MINLOC.html
[ref-gfortran-minval]: https://gcc.gnu.org/onlinedocs/gfortran/MINVAL.html
[ref-gfortran-product]: https://gcc.gnu.org/onlinedocs/gfortran/PRODUCT.html
[ref-gfortran-sum]: https://gcc.gnu.org/onlinedocs/gfortran/SUM.html
[wiki-array-programming]: https://en.wikipedia.org/wiki/Array_programming
