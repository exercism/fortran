# About

A derived type, from the [Derived Types concept][concept-derived-types], can hold procedures as well as data.
A procedure that belongs to a type is called a *type-bound procedure*.
Fortran added them in Fortran 2003, together with the other features for [object-oriented programming][wiki-oop].

They play the part of methods in Python, Java and C++: a value carries its own operations, and code that uses it calls them with `%`.

## Binding a procedure to a type

The type lists its procedures after a `contains` line, inside the type definition.
The procedures themselves are ordinary module procedures, written after the module's own `contains`:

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

Each `procedure` line is a *binding*, which gives a procedure a name in the type:

- `procedure :: increment` binds the subroutine `increment` under its own name.
- `procedure :: total => counter_total` binds the function `counter_total` under the name `total`.

One line can list several bindings, as in `procedure :: increment, add`.

Renaming with `=>` is common, since a module often defines several types, each with its own `total` or `describe`.
The procedures cannot all be called `total` in one module, but each type can bind its own procedure, such as `counter_total` or `timer_total`, under the name `total`.

A binding cannot have the same name as a component of the type: a component `count` and a binding `count` is a compile error.

## The passed object: `class`

The first argument of each bound procedure receives the value that the procedure is called on, the *passed object*.

It must be declared with `class(counter)`, not `type(counter)`.
Using `type` is a compile error, which GFortran reports as `Non-polymorphic passed-object dummy argument`.
`class(counter)` accepts a `counter`, and also any type that extends `counter`, as the [Type Extension concept][concept-type-extension] shows; that is what *polymorphic* means here.

The name of the argument is up to you.
`self` is the usual choice, as in Python; `this`, as in Java and C++, is also common.

The intent of the passed object says what the procedure may do with it:

- `intent(in)`: the procedure only reads it, as `counter_total` does.
  Changing a component is then a compile error, such as `Dummy argument 'self' with INTENT(IN) in variable definition context`.
- `intent(inout)`: the procedure may change it, as `increment` does, and the caller's value changes, as with any `intent(inout)` argument from the [Subroutines concept][concept-subroutines].

## Calling a type-bound procedure

A type-bound procedure is called with `%`, like a component.
The passed object is not in the argument list: it is the value before the `%`.

```fortran
type(counter) :: c

call c%increment()
call c%increment
c%total()   ! => 2
```

A subroutine is called with `call`, with or without empty parentheses.
A function always needs its parentheses: `c%total` is a compile error, `Expected argument list`.

The value before the `%` must be a variable, not the result of a function.
`new_counter(5)%total()` is a compile error, `The leftmost part-ref in a data-ref cannot be a function reference`: assign the result to a variable first.

The other arguments follow in the parentheses, as for any procedure:

```fortran
subroutine add(self, n)
  class(counter), intent(inout) :: self
  integer, intent(in) :: n

  self%count = self%count + n
end subroutine add
```

With a binding `procedure :: add`, `call c%add(5)` adds 5 to `c%count`.

The procedure is still an ordinary module procedure, so `call increment(c)` also works, unless the module makes the procedure private, as shown below.
Python is similar: `c.increment()` is short for `Counter.increment(c)`.
Java and C++ have no such simple second form.

## Other objects as arguments

An argument after the passed object can be another value of the same type:

```fortran
logical function same_count(self, other)
  class(counter), intent(in) :: self
  class(counter), intent(in) :: other

  same_count = self%count == other%count
end function same_count
```

With a binding `procedure :: same_count`, `a%same_count(b)` compares `a` with `b`.
The other argument can be declared with `class` or with `type`: only the passed object must use `class`.

## Choosing the passed argument: `pass` and `nopass`

The passed object is normally the first argument.
The `pass` attribute names a different one:

```fortran
procedure, pass(self) :: add_to
```

Here `add_to(n, self)` takes the number first, but `call c%add_to(10)` still passes `c` as `self`.

A procedure with no passed object at all has the `nopass` attribute:

```fortran
type :: square
  real :: side = 1.0
contains
  procedure, nopass :: sides
end type square

...

integer function sides()
  sides = 4
end function sides
```

`s%sides()` is then `4` for any square `s`: the value before the `%` only chooses which binding to call.
Such a procedure is like a static method in Java or C++.

## Arrays of objects

A type-bound procedure is called on one value at a time: `call many%increment()`, with an array `many`, is a compile error.
Call it in a loop instead:

```fortran
do i = 1, size(many)
  call many(i)%increment()
end do
```

An elemental procedure, from the [Elemental Procedures concept][concept-elemental-procedures], also works on a whole array:

```fortran
elemental real function area(self)
  class(square), intent(in) :: self

  area = self%side ** 2
end function area
```

With a binding `procedure :: area`, `shapes%area()` is an array of the areas of every square in `shapes`.

## Private components

A component declared `private` can be used only by code in the type's own module:

```fortran
type :: counter
  integer, private :: count = 0
contains
  procedure :: increment
  procedure :: total => counter_total
end type counter
```

Outside the module, `c%count` is a compile error, `Component 'count' at (1) is a PRIVATE component of 'counter'`.
So the only way to change the count is through `increment`, and the only way to read it is through `total`.

Hiding data like this is called [encapsulation][wiki-encapsulation].
It lets the module make sure that a value always makes sense: here, the count changes only in the ways that `increment` allows.
A function such as `total`, which only reads a private component, is often called a *getter*, and a subroutine that sets one, after checking the new value, a *setter*.

A `private` statement at the start of the type makes every component private, and `public` then exposes chosen ones:

```fortran
type :: account
  private
  integer :: balance = 0
  character(len=:), allocatable, public :: owner
contains
  procedure :: deposit, current
end type account
```

### Private belongs to the module

In C++ and Java, private members are private to their class.
In Fortran, they are private to their module: every procedure in the module can use them, whether it is bound to the type or not.

```fortran
logical function richer(a, b)
  type(account), intent(in) :: a, b

  richer = a%balance > b%balance
end function richer
```

Python does not enforce privacy: a leading underscore, as in `_balance`, is only a convention, and a double underscore only renames the attribute.

### Building values with private components

A structure constructor cannot give a value to a private component outside the module.
`counter(5)` is then a compile error, but `counter()` works, since `count` has a default value.
A private component without a default value, unless it is `allocatable`, makes the structure constructor unusable outside the module.

So a module usually provides a function to build a new value:

```fortran
function new_counter(start) result(c)
  integer, intent(in) :: start
  type(counter) :: c

  c%count = max(start, 0)
end function new_counter
```

Such a function plays the part of a constructor in Python, Java or C++, and can check its arguments, as this one does.
A generic interface can even give it the name of the type, so that `counter(5)` calls `new_counter`; the [Operator Overloading concept][concept-operator-overloading] covers generic interfaces.

## Private bindings

A binding can be private too:

```fortran
procedure, private :: check
```

Then `s%check()` works inside the module, as a helper for the other procedures, but is a compile error outside it.

## Private module procedures

A module can make its procedures private, so that code outside can call them only through their bindings:

```fortran
module counters
  implicit none
  private
  public :: counter, new_counter

  type :: counter
  ...
```

The `private` statement makes every name in the module private, and `public` then exposes chosen ones.
Outside the module, `call c%increment()` still works, but `call increment(c)` does not.
This keeps the module's names out of the code that uses it, and lets the module rename its procedures freely.

## Further reading

- [Fortran-lang: Type-bound procedures][ref-fortran-type-bound-procedures]
- [Fortran-lang: Putting Fortran's object-related features to practical use][ref-fortran-oop]
- [Intel Fortran: Type-bound procedures][web-intel-type-bound-procedures]
- [Wikipedia: Method (computer programming)][wiki-method]
- [Wikipedia: Encapsulation][wiki-encapsulation]

[concept-derived-types]: https://exercism.org/tracks/fortran/concepts/derived-types
[concept-elemental-procedures]: https://exercism.org/tracks/fortran/concepts/elemental-procedures
[concept-operator-overloading]: https://exercism.org/tracks/fortran/concepts/operator-overloading
[concept-subroutines]: https://exercism.org/tracks/fortran/concepts/subroutines
[concept-type-extension]: https://exercism.org/tracks/fortran/concepts/type-extension
[ref-fortran-oop]: https://fortran-lang.org/learn/oop_features_in_fortran/
[ref-fortran-type-bound-procedures]: https://fortran-lang.org/learn/quickstart/derived_types/#type-bound-procedures
[web-intel-type-bound-procedures]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/type-bound-procedures.html
[wiki-encapsulation]: https://en.wikipedia.org/wiki/Encapsulation_(computer_programming)
[wiki-method]: https://en.wikipedia.org/wiki/Method_(computer_programming)
[wiki-oop]: https://en.wikipedia.org/wiki/Object-oriented_programming
