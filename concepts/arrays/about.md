# About

An [array][wiki-array] holds many values of the same type, one after the other, and gives each one a number, its *index*.
Fortran was designed for calculations on large amounts of numerical data, and arrays are at the heart of the language.

This concept is about arrays of one dimension, whose size is fixed when they are made.
The [Multi-dimensional Arrays concept][concept-multi-dimensional-arrays] covers arrays with rows and columns, and the [Allocatable Arrays concept][concept-allocatable-arrays] covers arrays whose size can change.

## Array constructors

An *array constructor* lists the values of an array between square brackets:

```fortran
[2, 3, 5, 7]          ! 4 integers
[1.5d0, 2.0d0]        ! 2 double precision numbers
[.true., .false.]     ! 2 logicals
```

Every value must have the same type: `[1, 2.5d0]` is a compile error.

Older code writes `(/ 2, 3, 5, 7 /)` instead of `[2, 3, 5, 7]`.
The two mean the same, but square brackets were only added in Fortran 2003.

A constructor can also hold an *implied `do` loop*, in parentheses, which gives one value for each value of its loop variable:

```fortran
[(i * i, i = 1, 5)]   ! => [1, 4, 9, 16, 25]
```

The loop variable, `i` here, must be declared as an `integer`, as in the [Loops concept][concept-loops].

## Declaring arrays

An array variable is declared with its size in parentheses after its name:

```fortran
integer :: counts(5)          ! 5 integers
double precision :: prices(3) ! 3 double precision numbers
```

The same can be written with the `dimension` attribute, which is handy for declaring several arrays of the same size:

```fortran
integer, dimension(5) :: counts, totals
```

A `parameter` from the [Basics concept][concept-basics] can be an array:

```fortran
integer, parameter :: primes(4) = [2, 3, 5, 7]
```

These are *explicit-shape* arrays: their size is part of their declaration, and never changes.

## Indexing

***Fortran counts positions from 1, not 0.***
`a(1)` is the first element of `a`, and `a(size(a))` is the last:

```fortran
integer :: a(5)

a = [10, 20, 30, 40, 50]
a(1)          ! => 10
a(3)          ! => 30
a(size(a))    ! => 50
```

Indexes go in parentheses, not square brackets as in C, Java, JavaScript and Python.
There are no negative indexes counting from the end, as in Python: `a(-1)` is simply out of bounds.

Compilers do not check indexes while the program runs, unless asked to.
An index outside the array, such as `a(0)` or `a(6)`, is a bug: it may read a meaningless value, change some other variable, or crash the program.
GFortran warns about a constant index that is out of bounds, and its [`-fcheck=bounds`][ref-gfortran-fcheck] option makes the program stop with an error message for any index that is out of bounds.

### Other lower bounds

The first index does not have to be 1.
A declaration can give both bounds, separated by a colon:

```fortran
integer :: z(0:3)     ! 4 elements, z(0) to z(3)
```

The built-in functions [`lbound`][ref-gfortran-lbound] and [`ubound`][ref-gfortran-ubound] give the lowest and highest index.
Arrays like this are rare, and every array in this syllabus starts at 1.

## The size of an array

The built-in function [`size`][ref-gfortran-size] gives the number of elements of an array:

```fortran
size([2, 3, 5, 7])   ! => 4
```

An array can have no elements at all.
A constructor for an empty array must say its type, since it has no values to show it: `[integer ::]` is an empty array of integers, and `size([integer ::])` is `0`.

## Assigning arrays

Assigning one array to another copies every element.
The two arrays must have the same size:

```fortran
integer :: a(5), b(5)

a = [10, 20, 30, 40, 50]
b = a
b(1) = 99
a(1)   ! => 10: a is a separate copy, so it has not changed
```

This differs from Python, Java and JavaScript, where assigning an array, or a list, makes a second name for the same array, and a change through one name is seen through the other.

Assigning arrays of different sizes, such as `a = [1, 2, 3]`, is an error.
GFortran catches it at compile time when it can, but not always.
An allocatable array is the exception: assignment gives it the new size, as the [Allocatable Arrays concept][concept-allocatable-arrays] explains.

Assigning a single value to an array sets every element to it:

```fortran
a = 0   ! => [0, 0, 0, 0, 0]
```

## Sections

An array *section* is part of an array, chosen with a range of indexes, as for substrings in the [Strings concept][concept-strings]:

```fortran
a = [10, 20, 30, 40, 50]
a(2:4)    ! => [20, 30, 40]
a(:2)     ! => [10, 20], from the start
a(4:)     ! => [40, 50], to the end
```

Both ends are included, as in a counted `do` loop.
If the end comes before the start, as in `a(3:2)`, the section is empty.

A third number, the *stride*, takes every so many elements, and a negative stride goes backwards:

```fortran
a(::2)      ! => [10, 30, 50]
a(5:1:-1)   ! => [50, 40, 30, 20, 10]
```

A section is an array in its own right: it can be passed to a function, or assigned to, which changes only those elements:

```fortran
a = 0
a(2:3) = [7, 8]   ! a => [0, 7, 8, 0, 0]
```

## Looping over an array

A counted `do` loop from the [Loops concept][concept-loops] visits each element in turn:

```fortran
total = 0
do i = 1, size(a)
  total = total + a(i)
end do
```

Using `size(a)` rather than a number such as `5` means the loop still works if the size of `a` changes.
For an empty array, `do i = 1, 0` runs zero times.

Many loops like this one can be replaced by a single built-in function, such as `sum(a)`, or by arithmetic on the whole array, such as `2 * a`.
The [Array Operations concept][concept-array-operations] explains them.

## Arrays as arguments

A dummy argument declared with `(:)` takes its size from the array that is passed.
It is called an *assumed-shape* array, and works like `len=*` for strings, from the [Strings concept][concept-strings]:

```fortran
integer function total(cards)
  integer, intent(in) :: cards(:)
  integer :: i

  total = 0
  do i = 1, size(cards)
    total = total + cards(i)
  end do
end function total

! total([1, 2, 4, 1])         ! => 8
! total(a(2:3))               ! => 50, with a = [10, 20, 30, 40, 50]
! total([integer ::])         ! => 0
```

An assumed-shape argument needs an *explicit interface*: the calling code must know the function's declaration.
A function in a module, as in this track, always has one.

An argument with `intent(in)` cannot be changed.
To change an array that is passed in, a procedure needs `intent(inout)`, which the [Subroutines concept][concept-subroutines] explains.

Older code often declares an array argument with an explicit size, such as `cards(n)`, and passes `n` as another argument.
Assumed shape is simpler and safer.

## Functions that return an array

A function can return an array.
Its result must be declared with its size, which can depend on the arguments, so a `result` clause from the [Basics concept][concept-basics] makes the declaration clearer:

```fortran
function doubled(cards) result(new_cards)
  integer, intent(in) :: cards(:)
  integer :: new_cards(size(cards))
  integer :: i

  do i = 1, size(cards)
    new_cards(i) = 2 * cards(i)
  end do
end function doubled

! doubled([1, 2, 4, 1])   ! => [2, 4, 8, 2]
```

The size can also come from an integer argument:

```fortran
function squares(n)
  integer, intent(in) :: n
  integer :: squares(n)
  integer :: i

  do i = 1, n
    squares(i) = i * i
  end do
end function squares

! squares(4)   ! => [1, 4, 9, 16]
```

The size of the result must be known when the function starts.
A function that cannot know it in advance, such as one that keeps only some of the elements, returns an allocatable array, from the [Allocatable Arrays concept][concept-allocatable-arrays].

## Arrays of strings

An array can hold strings, all with the same length, which belongs to the type of the array:

```fortran
character(len=6) :: names(3)

names = [character(len=6) :: "Ada", "Grace", "Alan"]
names(1)   ! => "Ada   "
```

The type at the start of the constructor pads each string to that length; without it, strings of different lengths are a compile error.
An argument declared as `character(len=*), intent(in) :: names(:)` accepts an array of any size, with strings of any length.

## Printing arrays

`print *` shows every element of an array, in order:

```fortran
print *, [2, 3, 5, 7]   ! prints 2 3 5 7, with blanks between them
```

[concept-allocatable-arrays]: https://exercism.org/tracks/fortran/concepts/allocatable-arrays
[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-loops]: https://exercism.org/tracks/fortran/concepts/loops
[concept-multi-dimensional-arrays]: https://exercism.org/tracks/fortran/concepts/multi-dimensional-arrays
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
[concept-subroutines]: https://exercism.org/tracks/fortran/concepts/subroutines
[ref-gfortran-fcheck]: https://gcc.gnu.org/onlinedocs/gfortran/Code-Gen-Options.html#index-fcheck
[ref-gfortran-lbound]: https://gcc.gnu.org/onlinedocs/gfortran/LBOUND.html
[ref-gfortran-size]: https://gcc.gnu.org/onlinedocs/gfortran/SIZE.html
[ref-gfortran-ubound]: https://gcc.gnu.org/onlinedocs/gfortran/UBOUND.html
[wiki-array]: https://en.wikipedia.org/wiki/Array_(data_structure)
