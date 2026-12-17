# Introduction

## Derived Types

A *derived type* groups a fixed set of named values, called *components*, into a single value.
It is much like a `struct` in C or Go, or a class with only data in Python or Java.

### Defining a type

A type is defined in a module, before `contains`, between `type ::` and `end type`:

```fortran
module geometry
  implicit none

  type :: point
    integer :: x
    integer :: y
  end type point

  type :: person
    character(len=:), allocatable :: name
    integer :: age
  end type person

contains

  ! procedures go here

end module geometry
```

Each component is declared like a variable.
A string declared `character(len=:), allocatable`, with a deferred length as in the [Strings concept][concept-strings], makes a good component, since it takes the length of whatever is assigned to it.

A variable of the type is declared with `type(...)`:

```fortran
type(point) :: p
type(person) :: fred
```

### Components: `%`

Fortran uses `%`, not a dot, to pick out a component, which can be read or changed like a variable:

```fortran
p%x = 3
p%y = 4

p%x + p%y   ! => 7
```

### Structure constructors

The name of the type is also a function, the *structure constructor*, which makes a new value from a value for each component:

```fortran
p = point(3, 4)                      ! by position, in the order of the definition
fred = person(name="Fred", age=46)   ! by keyword, in any order
```

A component can have a default value, given in its declaration.
Every variable of the type then starts with that value, and the constructor may leave the component out:

```fortran
type :: player
  character(len=:), allocatable :: name
  integer :: score = 0
end type player
```

```fortran
type(player) :: ada

ada%score                    ! => 0
ada = player(name="Ada")
ada%score                    ! => 0
```

### Nested types

A component can be of another derived type.
Each `%` then goes one level deeper:

```fortran
type :: circle
  type(point) :: center
  integer :: radius
end type circle

type(circle) :: c

c = circle(point(1, 2), 5)
c%center%y   ! => 2
```

### Types as arguments and results

A value of a derived type can be passed to a procedure, and returned from one, like any other value:

```fortran
function midpoint(p, q) result(m)
  type(point), intent(in) :: p, q
  type(point) :: m

  m = point((p%x + q%x) / 2, (p%y + q%y) / 2)
end function midpoint
```

A subroutine, from the [Subroutines concept][concept-subroutines], can change a component of an `intent(inout)` argument, and so change the caller's own value.

Assignment copies every component, so after `b = a`, changing `b%x` does not change `a`.

### Comparing

`==` does not work on derived types: `a == b` is a compile error.
To compare two values, compare the components that matter, one by one:

```fortran
logical function same_point(p, q)
  type(point), intent(in) :: p, q

  same_point = p%x == q%x .and. p%y == q%y
end function same_point
```

[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
[concept-subroutines]: https://exercism.org/tracks/fortran/concepts/subroutines
