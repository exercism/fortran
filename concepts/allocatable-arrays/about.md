# About

The arrays of the [Arrays concept][concept-arrays] have a size that is fixed when they are declared, or taken from the caller's array.
An *allocatable* array gets its size while the program runs, and can be given a new size at any time.
It is how Fortran handles data whose size is not known in advance, such as the elements that pass a test, or a list that grows.

## Declaring and allocating

The `allocatable` attribute declares an array without a size, with a colon for each dimension, as for the arrays of the [Multi-dimensional Arrays concept][concept-multi-dimensional-arrays]:

```fortran
integer, allocatable :: scores(:)
```

At first, the array has no elements at all: it is *unallocated*, and using its elements is a bug.
The `allocate` statement gives it a size:

```fortran
allocate(scores(5))
size(scores)   ! => 5
```

The new elements have no defined values until they are set.
The `source=` argument, added in Fortran 2003, sets them all at once:

```fortran
allocate(scores(5), source=0)   ! scores => [0, 0, 0, 0, 0]
```

A size of `0` gives an empty array, which is allocated, but has no elements.

## `allocated` and `deallocate`

The built-in function `allocated` tells whether an array is allocated:

```fortran
integer, allocatable :: scores(:)

allocated(scores)   ! => .false.
allocate(scores(3))
allocated(scores)   ! => .true.
```

The `deallocate` statement frees the memory, and makes the array unallocated again:

```fortran
deallocate(scores)
allocated(scores)   ! => .false.
```

Both statements stop the program with an error if the array is in the wrong state:

- allocating an array that is already allocated: `Attempting to allocate already allocated variable 'scores'`;
- deallocating an array that is not allocated: `Attempt to DEALLOCATE unallocated 'scores'`.

So check with `allocated` first, when the array might be in either state:

```fortran
if (allocated(scores)) deallocate(scores)
```

`allocate` and `deallocate` also take a `stat=` argument, which makes them report a failure in an integer variable instead of stopping the program, as the [Errors concept][concept-errors] explains.

A local allocatable array is deallocated automatically when its procedure returns, so a procedure seldom needs `deallocate` for its own arrays.

## Assignment allocates

Assigning a whole array to an allocatable array gives it the size and the values of the right-hand side, allocating or reallocating it as needed:

```fortran
integer, allocatable :: cards(:)

cards = [5, 9, 7]   ! allocated, with size 3
cards = [1, 2]      ! reallocated, with size 2
```

This *reallocation on assignment* was added in Fortran 2003, and is the usual way to give an allocatable array its values.
It needs no `allocate` statement.

It applies only to the whole array.
Assigning to elements or a section, such as `cards(1) = 4` or `cards(:) = 0`, needs the array to be allocated already, and never changes its size.

### Growing and shrinking

An array constructor can hold whole arrays as well as single values, which makes growing an array short:

```fortran
cards = [5, 9, 7]
cards = [cards, 8]      ! => [5, 9, 7, 8], at the end
cards = [3, cards]      ! => [3, 5, 9, 7, 8], at the start
```

Sections from the [Arrays concept][concept-arrays] remove elements, or insert them in the middle:

```fortran
cards = [3, 5, 9, 7, 8]
cards = [cards(:2), cards(4:)]      ! => [3, 5, 7, 8], without position 3
cards = [cards(:2), 6, cards(3:)]   ! => [3, 5, 6, 7, 8], with 6 at position 3
```

A section such as `cards(6:)`, which starts after the last element, is empty, so the same code also works at either end of the array.

The array on the right-hand side must be allocated.
GFortran happens to treat `[cards, 8]` as `[8]` when `cards` is unallocated, even with its run-time checks, but that is not standard Fortran, and other compilers may give a wrong result or crash.

### Growing one element at a time

`[cards, 8]` builds a new array, copies every element into it, and then replaces `cards`.
In a loop, the copying adds up, and adding `n` elements one at a time copies about `n * n / 2` elements in all.
This differs from Python's lists, Java's `ArrayList` and C++'s `std::vector`, which keep spare room at the end, so that adding an element seldom copies anything.

For a few dozen elements this does not matter.
For many, count the elements first, then allocate the array once, with the right size:

```fortran
function evens(values) result(found)
  integer, intent(in) :: values(:)
  integer, allocatable :: found(:)
  integer :: i, n

  allocate(found(count(mod(values, 2) == 0)))
  n = 0
  do i = 1, size(values)
    if (mod(values(i), 2) == 0) then
      n = n + 1
      found(n) = values(i)
    end if
  end do
end function evens

! evens([1, 2, 3, 4, 6])   ! => [2, 4, 6]
```

`count`, from the [Array Operations concept][concept-array-operations], gives the size before any element is stored.

## `move_alloc`

The built-in subroutine `move_alloc(from, to)` moves an allocation from one array to another, without copying any elements.
Afterwards, `to` has the size and values that `from` had, and `from` is unallocated.

It is the usual way to replace an array with a bigger one that has been filled by hand:

```fortran
integer, allocatable :: cards(:), bigger(:)

cards = [5, 9, 7]
allocate(bigger(2 * size(cards)))
bigger(:size(cards)) = cards
call move_alloc(bigger, cards)
! size(cards) => 6, with the first three elements 5, 9 and 7
! allocated(bigger) => .false.
```

Growing the array by a fixed fraction of its size whenever it is full, and keeping a count of the elements in use, is how Python's lists, Java's `ArrayList` and C++'s `std::vector` make adding elements fast.

## Allocatable arguments

An argument declared `allocatable` lets a procedure allocate, reallocate or deallocate the caller's array:

```fortran
subroutine add_card(stack, card)
  integer, allocatable, intent(inout) :: stack(:)
  integer, intent(in) :: card

  stack = [stack, card]
end subroutine add_card

integer, allocatable :: hand(:)

hand = [4, 2]
call add_card(hand, 7)   ! hand => [4, 2, 7]
```

- The caller must pass an allocatable array: passing a fixed-size array to an `allocatable` argument is a compile error.
- With `intent(out)`, the caller's array is deallocated automatically when the procedure starts, so the procedure always starts from an unallocated array.
- With `intent(in)` or `intent(inout)`, the array may or may not be allocated when the procedure starts, so check with `allocated` before using it, if it could be unallocated.

A procedure that only reads or changes the elements, and never changes the size, does not need an allocatable argument.
An assumed-shape argument, such as `integer, intent(in) :: stack(:)`, accepts an allocatable array as well as any other, as long as it is allocated.

## Allocatable results

A function can return an allocatable array, whose size the function decides as it runs:

```fortran
function first_squares(n) result(squares)
  integer, intent(in) :: n
  integer, allocatable :: squares(:)
  integer :: i

  allocate(squares(n))
  do i = 1, n
    squares(i) = i * i
  end do
end function first_squares

! first_squares(4)   ! => [1, 4, 9, 16]
```

The function must allocate its result before it returns.
This is what the [Arrays concept][concept-arrays] could not do: a function such as `evens`, which keeps only some of the elements, cannot know the size of its result until it has looked at them.

## Allocatable strings

A deferred-length string, `character(len=:), allocatable`, from the [Strings concept][concept-strings], is allocatable in the same way: assignment gives it its length, and `allocated` tells whether it has a value.

## Further reading

- [Fortran-lang: Allocatable arrays][ref-fortran-allocatable]
- [GNU Fortran manual: `ALLOCATED`][ref-gfortran-allocated]
- [GNU Fortran manual: `MOVE_ALLOC`][ref-gfortran-move-alloc]
- [Intel Fortran: `ALLOCATE`][web-intel-allocate]
- [Wikipedia: Dynamic array][wiki-dynamic-array]

[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
[concept-errors]: https://exercism.org/tracks/fortran/concepts/errors
[concept-multi-dimensional-arrays]: https://exercism.org/tracks/fortran/concepts/multi-dimensional-arrays
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
[ref-fortran-allocatable]: https://fortran-lang.org/learn/quickstart/arrays_strings/#allocatable-dynamic-arrays
[ref-gfortran-allocated]: https://gcc.gnu.org/onlinedocs/gfortran/ALLOCATED.html
[ref-gfortran-move-alloc]: https://gcc.gnu.org/onlinedocs/gfortran/MOVE_005fALLOC.html
[web-intel-allocate]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/allocate-statement.html
[wiki-dynamic-array]: https://en.wikipedia.org/wiki/Dynamic_array
