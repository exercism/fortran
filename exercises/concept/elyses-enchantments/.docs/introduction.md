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
```

### Arrays as arguments and results

A dummy argument declared with `(:)` accepts an array of any size.
A function can also return an array.
The size of the result is part of its declaration, and can come from the arguments, such as `size(values)`, or an `integer` argument `n`.
The `result` clause, from the [Basics concept][concept-basics], gives the result a name of its own, so that it can be declared like any other variable:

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

[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-loops]: https://exercism.org/tracks/fortran/concepts/loops
