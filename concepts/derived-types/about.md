# About

A *derived type* groups a fixed set of named values, called *components*, into a single value.
Fortran has had them since Fortran 90.

They are much like a `struct` in C, Go or Julia, or a class with only data in Python or Java.
Fortran calls them derived types because they are built, or derived, from other types, such as `integer`, `character` and other derived types.

## Defining a type

A type is defined in a module, before `contains`, between `type ::` and `end type`:

```fortran
module geometry
  implicit none

  type :: point
    integer :: x
    integer :: y
  end type point

contains

  ! procedures that use points go here

end module geometry
```

Each component is declared like a variable, with any type: a number, a `logical`, a string, an array, fixed-size or `allocatable`, or another derived type.
A component has no `intent`, since it is not an argument.

Any program or module that uses `geometry` can use the type `point`.

A variable of the type is declared with `type(point)`:

```fortran
type(point) :: p
```

## Components: `%`

The `%` character picks out one component of a value, which can be read or changed like a variable:

```fortran
p%x = 3
p%y = 4

p%x + p%y   ! => 7
```

Python, Java, C, Go and Julia all use a dot, as in `p.x`, but Fortran uses `%`.
The dot is already part of operators such as `.and.`, so `p.x` would be ambiguous.

## Structure constructors

The name of a type is also a function, the *structure constructor*, which makes a new value from a value for each component:

```fortran
p = point(3, 4)          ! by position, in the order of the definition
p = point(y=4, x=3)      ! by keyword, in any order
```

Keywords are the names of the components, and make long constructors much easier to read.

## Default values

A component can have a default value, given in its declaration:

```fortran
type :: circle
  type(point) :: center = point(0, 0)
  integer :: radius = 1
end type circle
```

A constructor may leave out any component with a default value:

```fortran
type(circle) :: c

c = circle(radius=5)
c%center%x   ! => 0
```

A component without a default value must be given, or the constructor is a compile error, such as `No initializer for component 'radius' given in the structure constructor`.
The exception is an `allocatable` component, such as a deferred-length string: it can be left out, and is then unallocated.

A variable declared as `type(circle) :: c` starts with the default values, even before anything is assigned to it.
Components without a default value are undefined until they are set, as variables are.

A local variable of a type with default values gets them again on every call of its procedure.
This differs from a local variable initialized in its declaration, such as `integer :: total = 0`, which, as the [Basics concept][concept-basics] explains, keeps its value between calls.

## Nested types

A component can be of another derived type, as `center` is in `circle`.
Each `%` goes one level deeper:

```fortran
c = circle(point(1, 2), 5)

c%center%y   ! => 2
c%center     ! => point(1, 2), a value of type point
```

## Strings as components

A string component can have a fixed length, such as `character(len=20) :: name`.
Then every name is padded with blanks to 20 characters, and needs `trim` before it is joined to another string.

A deferred-length string, from the [Strings concept][concept-strings], is usually more convenient, since it takes the length of whatever is assigned to it:

```fortran
type :: person
  character(len=:), allocatable :: name
  integer :: age
end type person

type(person) :: fred

fred = person("Fred", 46)
len(fred%name)   ! => 4
```

## Types as arguments and results

A value of a derived type can be passed to a procedure, and returned from one, like any other value:

```fortran
function midpoint(p, q) result(m)
  type(point), intent(in) :: p, q
  type(point) :: m

  m = point((p%x + q%x) / 2, (p%y + q%y) / 2)
end function midpoint

subroutine move(c, dx, dy)
  type(circle), intent(inout) :: c
  integer, intent(in) :: dx, dy

  c%center%x = c%center%x + dx
  c%center%y = c%center%y + dy
end subroutine move
```

A subroutine with an `intent(inout)` argument, from the [Subroutines concept][concept-subroutines], changes the caller's own value, so `call move(c, 1, -1)` moves the caller's circle.

This lets a program pass a few meaningful values around, instead of many separate numbers and strings.

## Copying

Assignment copies every component, including the strings and nested types inside it:

```fortran
type(point) :: a, b

a = point(3, 4)
b = a
b%x = 10

a%x   ! => 3, unchanged
b%x   ! => 10
```

To change one component, assign to that component alone, as `b%x = 10` does.
Rebuilding the whole value from itself, as in `fred = person(fred%name, 47)`, is standard Fortran, but GFortran 13 has a bug that can lose a deferred-length string, here `name`, without any message.

This is like assigning a `struct` in C or Go.
It is unlike Python, Java and JavaScript, where assigning an object to a second variable makes both names refer to the same object, so that a change through one name is seen through the other.

## Comparing

`==` does not work on derived types:

```fortran
a == b   ! compile error: Operands of comparison operator '==' at (1) are TYPE(point)/TYPE(point)
```

Go's `==`, Python's dataclasses and Julia's immutable structs compare every field, but C, like Fortran, has no `==` for structs.
Fortran leaves it to you to decide what "equal" means for a type.
Two people with the same name might be the same person, while two points are equal only if every coordinate is.
So write a function that compares the components that matter:

```fortran
logical function same_point(p, q)
  type(point), intent(in) :: p, q

  same_point = p%x == q%x .and. p%y == q%y
end function same_point
```

For a nested type, compare the nested components too, perhaps with a function written for the nested type.
The [Operator Overloading concept][concept-operator-overloading] shows how to make `==` call such a function.

## Arrays of a type

An array can hold values of a derived type, and an array constructor can make one:

```fortran
type(point) :: corners(3)

corners = [point(0, 0), point(4, 0), point(0, 3)]

corners(2)%x   ! => 4
```

A component of a whole array is itself an array, so it can be used wherever an array can, including with the reductions from the [Array Operations concept][concept-array-operations]:

```fortran
corners%x           ! => [0, 4, 0]
maxval(corners%y)   ! => 3
```

## Printing

`print *` prints every component of a derived type, in order:

```fortran
print *, point(3, 4)   ! prints 3 and 4
```

But a type with an `allocatable` component, such as the deferred-length `name` of `person`, cannot be printed this way: it is a compile error, `Data transfer element at (1) cannot have ALLOCATABLE components`.
Print its components one by one instead.

## More about types

- A type can contain procedures as well as data, and can hide some components from the code that uses it, as the [Type-Bound Procedures concept][concept-type-bound-procedures] shows.
- A new type can extend an existing one, adding components, as the [Type Extension concept][concept-type-extension] shows.
- A type can define its own operators, such as `==` and `+`, as the [Operator Overloading concept][concept-operator-overloading] shows.

## Further reading

- [Fortran-lang: Derived types][ref-fortran-derived-types]
- [Intel Fortran: Derived data types][web-intel-derived-data-types]
- [Intel Fortran: Structure constructors][web-intel-structure-constructors]
- [Wikipedia: Record (computer science)][wiki-record]

[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[concept-operator-overloading]: https://exercism.org/tracks/fortran/concepts/operator-overloading
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
[concept-subroutines]: https://exercism.org/tracks/fortran/concepts/subroutines
[concept-type-bound-procedures]: https://exercism.org/tracks/fortran/concepts/type-bound-procedures
[concept-type-extension]: https://exercism.org/tracks/fortran/concepts/type-extension
[ref-fortran-derived-types]: https://fortran-lang.org/learn/quickstart/derived_types/
[web-intel-derived-data-types]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/derived-data-types.html
[web-intel-structure-constructors]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/structure-constructors.html
[wiki-record]: https://en.wikipedia.org/wiki/Record_(computer_science)
