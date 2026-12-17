# Introduction

## Arrays

An array holds many values of the same type, one after the other, and gives each one a number, its *index*.
The arrays in this concept have a fixed size.

### Array constructors and declarations

An *array constructor* lists the values of an array between square brackets.
An array variable is declared with its size in parentheses after its name:

```fortran
integer :: a(5)

a = [10, 20, 30, 40, 50]
```

Every value in an array must have the same type.
In this syllabus, a result that is an array is shown as an array constructor.

### Indexing

***Fortran counts positions from 1, not 0.***
An index goes in parentheses, and the built-in function `size` gives the number of elements:

```fortran
a(1)          ! => 10
a(3)          ! => 30
size(a)       ! => 5
a(size(a))    ! => 50
```

An element can be assigned to, like any variable:

```fortran
a(2) = 99     ! a => [10, 99, 30, 40, 50]
```

Compilers do not check indexes while the program runs, unless asked to.
An index outside the array, such as `a(0)` or `a(6)`, is a bug, which may give a meaningless value, change some other variable, or crash the program.

To check an index before using it, give the check an `if` of its own.
In `i <= size(a) .and. a(i) > 0`, Fortran may read `a(i)` even when `i` is too big, since it does not promise to skip the second half of `.and.` or `.or.`.

### Assigning arrays

Assigning one array to another of the same size copies every element, so the two can then change separately.
Assigning a single value to an array sets every element to it:

```fortran
integer :: b(5)

b = a         ! b is a copy of a
b = 0         ! b => [0, 0, 0, 0, 0], and a has not changed
```

### Sections

A *section* is part of an array, chosen with a range of indexes.
Both ends are included, and either end can be left out:

```fortran
a = [10, 20, 30, 40, 50]
a(2:4)    ! => [20, 30, 40]
a(:2)     ! => [10, 20], from the start
a(4:)     ! => [40, 50], to the end
```

A third number, the *step*, works as it does in a counted loop, from the [Loops concept][concept-loops], so a section can also skip elements or run backwards:

```fortran
a(1:5:2)    ! => [10, 30, 50]
a(3:1:-1)   ! => [30, 20, 10]
```

A section is an array in its own right, which can be passed to a function, or assigned to.

### Looping over an array

A counted `do` loop from the [Loops concept][concept-loops] visits each element in turn.
Looping up to `size(a)`, rather than a fixed number, makes the loop work for an array of any size.
Here, `total` and `i` are `integer` variables:

```fortran
total = 0
do i = 1, size(a)
  total = total + a(i)
end do
! total => 150
```

### Arrays as arguments and results

A dummy argument declared with `(:)` accepts an array of any size.
A function can also return an array.
The size of the result is part of its declaration, and can come from the arguments, such as `size(values)`, or an `integer` argument `n`.
As for strings, from the [Strings concept][concept-strings], the function needs a `result` clause:

```fortran
function reversed(values) result(new_values)
  integer, intent(in) :: values(:)
  integer :: new_values(size(values))
  integer :: i

  do i = 1, size(values)
    new_values(i) = values(size(values) - i + 1)
  end do
end function reversed

! reversed([1, 2, 3])   ! => [3, 2, 1]
```

An argument with `intent(in)` cannot be changed.
To return a changed array, assign the argument to the result, which copies it, then change the result.

### Arrays of strings

An array can hold strings, all with the same length.
As an argument, `character(len=*)` takes the length from the caller's array:

```fortran
character(len=*), intent(in) :: names(:)
```

`names(2)` is then the second string, and `names(2) == "Ada"` compares it with `"Ada"`, ignoring the blanks at its end.
Assigning a string to an element pads it with blanks, or cuts it short, to the element's length, as for any `character` variable.

In an array constructor, all the strings must have the same length, unless the constructor starts with their type.
Then shorter strings are padded with blanks:

```fortran
[character(len=6) :: "Ada", "Grace", "Alan"]   ! => ["Ada   ", "Grace ", "Alan  "]
```

[concept-loops]: https://exercism.org/tracks/fortran/concepts/loops
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
