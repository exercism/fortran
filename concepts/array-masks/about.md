# About

A *mask* is a `logical` array that picks out some elements of another array, the elements where the mask is `.true.`.
Masks let Fortran select, search, change and summarize parts of an array, still without a loop.

## Making a mask

A comparison on a whole array, from the [Array Operations concept][concept-array-operations], gives a mask:

```fortran
integer :: a(6), b(6)
logical :: odd(6)

a = [3, 8, 5, 2, 9, 4]
odd = mod(a, 2) /= 0      ! => [.true., .false., .true., .false., .true., .false.]
```

`mod`, like many built-in functions, works on every element of an array.

The logical operators from the [Booleans concept][concept-booleans] combine masks element by element:

```fortran
odd .and. a > 4           ! => [.false., .false., .true., .false., .true., .false.]
.not. odd                 ! => [.false., .true., .false., .true., .false., .true.]
```

A mask can be stored in a variable, as `odd` is here, or written straight into the call that uses it.

## The `mask` argument

Most reductions take an optional `mask` argument, which makes them use only the elements where the mask is `.true.`:

```fortran
sum(a, mask=odd)              ! => 17, the sum of 3, 5 and 9
maxval(a, mask=.not. odd)     ! => 8, the largest even element
product(a, mask=a < 4)        ! => 6, the product of 3 and 2
```

`sum`, `product`, `maxval`, `minval`, `maxloc`, `minloc` and `findloc` all accept `mask`.
`count`, `any` and `all` do not need one, since their argument is already a mask.

If the mask selects nothing, the result is the result for an empty array: `0` for `sum`, but the most negative integer for `maxval`.
So check with `any(mask)` first, if the mask might select nothing:

```fortran
maxval(a, mask=a > 100)   ! => -2147483648 in GFortran: no element is above 100
```

## Selecting elements: `pack`

[`pack`][ref-gfortran-pack] gives a new array of the elements where the mask is `.true.`, in their original order:

```fortran
pack(a, odd)        ! => [3, 5, 9]
pack(a, a > 100)    ! => an empty array
```

This is the Fortran version of filtering, as with `filter` in JavaScript and list comprehensions in Python.

The size of the result is the number of `.true.` elements of the mask, so it is not known in advance.
A function that returns the result of `pack` can declare its result as allocatable, from the [Allocatable Arrays concept][concept-allocatable-arrays], so that it takes whatever size is assigned to it:

```fortran
function between(values, low, high) result(found)
  integer, intent(in) :: values(:)
  integer, intent(in) :: low, high
  integer, allocatable :: found(:)

  found = pack(values, values >= low .and. values <= high)
end function between

! between([3, 8, 5, 2, 9, 4], 4, 8)   ! => [8, 5, 4]
```

Another way is to work out the size in the declaration, with `count` of the same mask, as in `integer :: found(count(values >= low .and. values <= high))`.

`pack` has an optional third argument, an array that fills the rest of the result, so that the result has the size of that array:

```fortran
pack(a, a > 4, [0, 0, 0, 0, 0, 0])   ! => [8, 5, 9, 0, 0, 0]
```

[`unpack`][ref-gfortran-unpack] does the opposite, spreading the elements of one array into the `.true.` positions of a mask.

## Choosing element by element: `merge`

[`merge(tsource, fsource, mask)`][ref-gfortran-merge] chooses, for each element, the element of `tsource` where the mask is `.true.`, and the element of `fsource` where it is `.false.`:

```fortran
merge(0, a, odd)        ! => [0, 8, 0, 2, 0, 4]
merge(a, -a, a > 4)     ! => [-3, 8, 5, -2, 9, -4]
```

A single value, such as the `0` here, counts as that value in every element.
Note the order: the value for `.true.` comes first, unlike Python's conditional expression, `x if condition else y`, where the condition comes between the two values.

`merge` also works on single values, as the [Booleans concept][concept-booleans] showed.
Both values are always worked out, whichever is chosen, so `merge` cannot guard a calculation that would fail, such as a division by zero.

## Changing elements: `where`

The [`where`][web-intel-where] statement assigns only to the elements where a mask is `.true.`, and leaves the others alone:

```fortran
b = a
where (a > 4) b = 0      ! b => [3, 0, 0, 2, 0, 4]
```

The `where` construct has a block of assignments for the `.true.` elements and, after `elsewhere`, a block for the others:

```fortran
where (a > 4)
  b = 10 * a
elsewhere
  b = 0
end where
! b => [0, 80, 50, 0, 90, 0]
```

Inside the construct, each assignment works element by element, using only the elements chosen by the mask.
A `where` block may contain only assignments to arrays of the same size as the mask, and other `where` constructs: no `if`, no loops, and no assignments to single variables.

`where` changes an existing array, so it often follows a copy, as `b = a` above.
`merge` gives a new array, so it fits inside an expression.
Use whichever reads better.

## Searching: `findloc`

[`findloc`][ref-gfortran-findloc], new in Fortran 2008, gives the position of the first element equal to a value, or `0` if there is none.
Like `maxloc`, from the [Array Operations concept][concept-array-operations], it needs `dim=1` to return a single `integer`:

```fortran
findloc(a, 5, dim=1)        ! => 3
findloc(a, 7, dim=1)        ! => 0, since 7 is not in a
```

To find the first element that meets a condition, search a mask for `.true.`:

```fortran
findloc(a > 4, .true., dim=1)      ! => 2, the position of 8
```

The argument `back=.true.` gives the last position instead of the first:

```fortran
findloc([1, 2, 1], 1, dim=1, back=.true.)   ! => 3
```

## Further reading

The Fortran-lang site describes [`pack`][ref-fortran-pack], [`merge`][ref-fortran-merge] and [`findloc`][ref-fortran-findloc], with examples.

[concept-allocatable-arrays]: https://exercism.org/tracks/fortran/concepts/allocatable-arrays
[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[concept-booleans]: https://exercism.org/tracks/fortran/concepts/booleans
[ref-fortran-findloc]: https://fortran-lang.org/learn/intrinsics/array/#findloc
[ref-fortran-merge]: https://fortran-lang.org/learn/intrinsics/array/#merge
[ref-fortran-pack]: https://fortran-lang.org/learn/intrinsics/array/#pack
[ref-gfortran-findloc]: https://gcc.gnu.org/onlinedocs/gfortran/FINDLOC.html
[ref-gfortran-merge]: https://gcc.gnu.org/onlinedocs/gfortran/MERGE.html
[ref-gfortran-pack]: https://gcc.gnu.org/onlinedocs/gfortran/PACK.html
[ref-gfortran-unpack]: https://gcc.gnu.org/onlinedocs/gfortran/UNPACK.html
[web-intel-where]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/where.html
