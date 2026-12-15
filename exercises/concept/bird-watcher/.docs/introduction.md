# Introduction

## Array Operations

Fortran can work on a whole array at once, without a loop.

### Arithmetic on whole arrays

Arithmetic on two arrays of the same size works element by element, and a single value combines with every element:

```fortran
integer :: a(5), b(5)

a = [3, 1, 4, 1, 5]
b = [2, 7, 1, 8, 2]

a + b       ! => [5, 8, 5, 9, 7]
a * 2       ! => [6, 2, 8, 2, 10]
```

The result of an expression like `a + b` is an array, which can be assigned to an array variable of the same size, or to a function's array result.
Arrays of different sizes are a bug, which the compiler cannot always detect.

The usual rules for types apply to each element, so dividing by a `double precision` value gives a `double precision` array:

```fortran
a / 2       ! => [1, 0, 2, 0, 2], by integer division
a / 2.0d0   ! => [1.5d0, 0.5d0, 2.0d0, 0.5d0, 2.5d0]
```

### Comparing whole arrays

A comparison also works element by element, and gives an array of `logical` values:

```fortran
a > 2       ! => [.true., .false., .true., .false., .true.]
```

An `if` needs a single `logical`, not an array of them.
The functions below turn an array of logicals into a single value.

### Reductions

These built-in functions reduce an array to a single value:

| Function     | Result                                                   |
| ------------ | -------------------------------------------------------- |
| `sum(a)`     | the sum of the elements                                  |
| `product(a)` | the product of the elements                              |
| `maxval(a)`  | the largest element                                      |
| `minval(a)`  | the smallest element                                     |
| `count(m)`   | the number of `.true.` elements of a `logical` array `m` |
| `any(m)`     | `.true.` if any element of `m` is `.true.`               |
| `all(m)`     | `.true.` if every element of `m` is `.true.`             |

```fortran
sum(a)          ! => 14
maxval(a)       ! => 5
count(a > 2)    ! => 3
all(a > 0)      ! => .true.
all(a == b)     ! => .false., since the arrays differ
```

A reduction can also take a section, from the [Arrays concept][concept-arrays], such as `sum(a(2:4))`.

### Finding positions

`maxloc` and `minloc` give the position of the largest or smallest element, or the first of them if several are equal.
For an array of one dimension, give them the argument `dim=1`, so that they return a single `integer`:

```fortran
maxloc(a, dim=1)   ! => 5
minloc(a, dim=1)   ! => 2, the first of the two 1s
```

Without `dim=1`, they return an array with one element.

[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
