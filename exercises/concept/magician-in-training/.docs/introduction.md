# Introduction

## Allocatable Arrays

The arrays of the [Arrays concept][concept-arrays] have a fixed size.
An *allocatable* array gets its size while the program runs, and can be given a new size at any time.

### Declaring and allocating

The `allocatable` attribute declares an array without a size:

```fortran
integer, allocatable :: scores(:)
```

At first, the array has no elements at all: it is *unallocated*.
The `allocate` statement gives it a size, and the `deallocate` statement makes it unallocated again.
The built-in function `allocated` tells which state it is in:

```fortran
allocated(scores)   ! => .false.
allocate(scores(3))
allocated(scores)   ! => .true.
size(scores)        ! => 3
deallocate(scores)
allocated(scores)   ! => .false.
```

Allocating an array that is already allocated, or deallocating one that is not, stops the program with an error.
So check with `allocated` first, when the array might be in either state.

### Assignment allocates

Assigning a whole array to an allocatable array gives it the size and the values of the right-hand side, without any `allocate` statement:

```fortran
scores = [5, 9, 7]   ! size 3
scores = [1, 2]      ! size 2
```

An array constructor can hold whole arrays and sections, as well as single values.
So assignment can make an array longer or shorter:

```fortran
scores = [5, 9, 7]
scores = [scores, 8]    ! => [5, 9, 7, 8]
scores = [3, scores]    ! => [3, 5, 9, 7, 8]
scores = scores(2:)     ! => [5, 9, 7, 8]
```

A section that starts just after the last element is empty, such as `scores(5:)` for the four elements of `scores` above.

The array on the right-hand side must already be allocated.

### Allocatable arguments

An argument declared `allocatable` lets a subroutine change the size of the caller's array.
The caller must pass an allocatable array:

```fortran
subroutine add_score(scores, score)
  integer, allocatable, intent(inout) :: scores(:)
  integer, intent(in) :: score

  scores = [scores, score]
end subroutine add_score
```

An `allocatable, intent(inout)` argument may arrive unallocated, so check with `allocated` before using it, if that could happen.

### Allocatable results

A function can return an allocatable array, whose size it decides while it runs, such as the number of elements that pass a test.
The function must allocate its result before it returns, with `allocate` or by assignment:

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

[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
