# Introduction

## Array Masks

A *mask* is a `logical` array that picks out some elements of another array, the elements where the mask is `.true.`.
A comparison on a whole array gives a mask, as in the [Array Operations concept][concept-array-operations]:

```fortran
integer :: a(6), b(6)

a = [3, 8, 5, 2, 9, 4]
a > 4                   ! => [.false., .true., .true., .false., .true., .false.]
```

Many built-in functions, such as `mod`, also work on every element of an array, and `.and.`, `.or.` and `.not.` combine masks element by element:

```fortran
mod(a, 3)               ! => [0, 2, 2, 2, 0, 1]
a > 2 .and. a < 9       ! => [.true., .true., .true., .false., .false., .true.]
```

### The `mask` argument

Reductions such as `sum`, `product`, `maxval` and `minval` take an optional `mask` argument, which makes them use only the elements where the mask is `.true.`.
It is written with its name, `mask=`, as `dim=` was for `maxloc`:

```fortran
sum(a, mask=a > 4)      ! => 22, the sum of 8, 5 and 9
maxval(a, mask=a < 5)   ! => 4
```

### Selecting elements: `pack`

`pack(array, mask)` gives a new array of the elements where the mask is `.true.`, in their original order:

```fortran
pack(a, a > 4)          ! => [8, 5, 9]
```

The size of the result is the number of `.true.` elements in the mask, which `count` gives.

### Choosing element by element: `merge` and `where`

`merge(tsource, fsource, mask)` chooses, for each element, the element of `tsource` where the mask is `.true.`, and the element of `fsource` where it is `.false.`.
A single value counts as that value in every element:

```fortran
merge(0, a, a > 4)      ! => [3, 0, 0, 2, 0, 4]
```

The `where` statement does the same job by changing an array: it assigns only to the elements where the mask is `.true.`, and leaves the others alone.

```fortran
b = a
where (a > 4) b = 0     ! b => [3, 0, 0, 2, 0, 4]
```

### Searching: `findloc`

`findloc(array, value, dim=1)` gives the position of the first element equal to `value`, or `0` if there is none.
As with `maxloc`, `dim=1` makes it return a single `integer`:

```fortran
findloc(a, 2, dim=1)    ! => 4
findloc(a, 7, dim=1)    ! => 0
```

Searching a mask for `.true.` finds the first element that meets a condition:

```fortran
findloc(a > 4, .true., dim=1)   ! => 2, the position of 8
```

[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
