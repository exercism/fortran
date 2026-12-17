# Introduction

## Type-Bound Procedures

A derived type, from the [Derived Types concept][concept-derived-types], can hold procedures as well as data.
A procedure that belongs to a type is called a *type-bound procedure*, much like a method in Python, Java or C++.

### Binding a procedure to a type

The type lists its procedures after a `contains` line, inside the type definition.
The procedures themselves are written as usual, after the module's own `contains`:

```fortran
module counters
  implicit none

  type :: counter
    integer :: count = 0
  contains
    procedure :: increment
    procedure :: total => counter_total
  end type counter

contains

  subroutine increment(self)
    class(counter), intent(inout) :: self

    self%count = self%count + 1
  end subroutine increment

  integer function counter_total(self)
    class(counter), intent(in) :: self

    counter_total = self%count
  end function counter_total

end module counters
```

Each `procedure` line is a *binding*.
`procedure :: increment` binds the subroutine `increment` under its own name.
`procedure :: total => counter_total` binds the function `counter_total` under the name `total`.

### The passed object: `class`

The first argument of each bound procedure is the value the procedure is called on, the *passed object*.
It is declared with `class(counter)`, not `type(counter)`: using `type` is a compile error.
`class` also accepts types built on top of `counter`, which this concept does not cover; for now, always use `class` for the passed object.

The name `self` is only a convention, as in Python; `this`, as in Java and C++, is also common.
A subroutine that changes the object declares it `intent(inout)`, and one that only reads it declares it `intent(in)`.

### Calling a type-bound procedure

A type-bound procedure is called with `%`, like a component.
The passed object is not in the argument list: it is the value before the `%`.

```fortran
type(counter) :: c

call c%increment()
call c%increment()
c%total()   ! => 2
```

A function needs its parentheses, even with no arguments: `c%total` is a compile error.

The other arguments follow in the parentheses, as usual.
With a binding `procedure :: add` for this subroutine:

```fortran
subroutine add(self, n)
  class(counter), intent(inout) :: self
  integer, intent(in) :: n

  self%count = self%count + n
end subroutine add
```

`call c%add(5)` adds 5 to `c%count`.

An argument can also be another value of the same type, declared with `class(counter)` or `type(counter)`:

```fortran
logical function same_count(self, other)
  class(counter), intent(in) :: self
  class(counter), intent(in) :: other

  same_count = self%count == other%count
end function same_count
```

With a binding `procedure :: same_count`, `a%same_count(b)` compares `a` with `b`.

### Private components

A component declared `private` can be used only by code in the type's own module:

```fortran
type :: counter
  integer, private :: count = 0
contains
  procedure :: increment
  procedure :: add
  procedure :: total => counter_total
end type counter
```

Outside the module, `c%count` is now a compile error, so the only way to change the count is through `increment` and `add`, and the only way to read it is `total`.
This lets the module's procedures decide how the count may change: `add` could, for example, ignore a negative number.

A structure constructor cannot be given a value for a private component outside the module.
So a module usually provides a function that builds a new value.
It is an ordinary module function, not a binding, since there is no value to call it on yet:

```fortran
function new_counter(start) result(c)
  integer, intent(in) :: start
  type(counter) :: c

  c%count = start
end function new_counter
```

[concept-derived-types]: https://exercism.org/tracks/fortran/concepts/derived-types
