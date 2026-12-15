# About

*Operator overloading* gives an existing operator, such as `+` or `==`, a meaning for a type of your own, or defines a new operator, such as `.dot.`.
Fortran has had it since Fortran 90, through `interface` blocks that map each operator to one or more functions.

Many languages have it: C++ with `operator+`, Python with methods such as `__add__`, C# with `static operator` methods, and Julia by adding methods to `Base.:+`.
C, Java and Go do not.

## Why

The [Derived Types concept][concept-derived-types] showed that `==` does not work on a derived type: `a == b` is a compile error, and so is `a + b`.
Fortran does not guess what "equal" or "sum" should mean for your type, but lets you say.

With a type for vectors, and a function to add two of them, these lines do the same thing:

```fortran
w = add_vectors(add_vectors(u, v), x)
w = u + v + x
```

The second is easier to read, especially for mathematical types such as vectors, fractions, money or complex numbers.
This is the main reason to overload operators: code that looks like the mathematics it implements.

The examples below use this type:

```fortran
type :: vector
  integer :: x
  integer :: y
end type vector
```

## Overloading an existing operator

An `interface operator(...)` block in a module, before `contains`, names the module procedure for the operator: a function defined in the same module, after `contains`.

```fortran
module vectors
  implicit none

  type :: vector
    integer :: x
    integer :: y
  end type vector

  interface operator(+)
    module procedure add_vectors
  end interface

contains

  function add_vectors(a, b) result(c)
    type(vector), intent(in) :: a, b
    type(vector) :: c

    c = vector(a%x + b%x, a%y + b%y)
  end function add_vectors

end module vectors
```

```fortran
u = vector(1, 2)
v = vector(3, 4)

u + v               ! => vector(4, 6)
add_vectors(u, v)   ! => vector(4, 6): the function can still be called by name
```

The rules for the procedure:

- It is a function.
- A binary operator has two arguments, the left operand first; a unary operator has one.
- Every argument is `intent(in)`: an operator does not change its operands.
- The result can be of any type: `.dot.` below returns an integer, and comparisons return a `logical`.

The block can end with `end interface` or `end interface operator(+)`.

Every operator can be overloaded this way: the arithmetic operators `+`, `-`, `*`, `/` and `**`, the concatenation operator `//`, the comparisons, and the logical operators `.and.`, `.or.`, `.not.`, `.eqv.` and `.neqv.`.
Assignment, `=`, is not an operator, and has its own block, described below.

## Several procedures for one operator

An interface block can list several procedures, separated by commas, or there can be several blocks for the same operator.
The compiler picks the procedure whose arguments match the operands, by their types, their number and their rank (number of dimensions):

```fortran
interface operator(-)
  module procedure subtract_vectors, negate_vector
end interface
```

```fortran
u - v   ! => subtract_vectors(u, v)
-u      ! => negate_vector(u)
```

The same applies to operands of different types.
A function `scale_vector(v, k)`, with a vector `v` and an integer `k`, makes `v * 2` work, but not `2 * v`: the compiler does not reorder the operands, even for an operator that is usually commutative.
For `2 * v`, add a second function with the integer first:

```fortran
interface operator(*)
  module procedure scale_vector, scale_vector_left
end interface

! ... after contains:

function scale_vector_left(k, v) result(c)
  integer, intent(in) :: k
  type(vector), intent(in) :: v
  type(vector) :: c

  c = scale_vector(v, k)
end function scale_vector_left
```

## Comparison operators

A comparison returns a `logical`:

```fortran
interface operator(==)
  module procedure vectors_equal
end interface

! ... after contains:

logical function vectors_equal(a, b)
  type(vector), intent(in) :: a, b

  vectors_equal = a%x == b%x .and. a%y == b%y
end function vectors_equal
```

Fortran never derives one comparison from another.
Defining `==` does not define `/=`, and defining `<` defines none of `<=`, `>` and `>=`: each needs its own function, or using it is a compile error such as `Operands of comparison operator '>' at (1) are TYPE(vector)/TYPE(vector)`.
The functions can use each other, though:

```fortran
logical function vectors_differ(a, b)
  type(vector), intent(in) :: a, b

  vectors_differ = .not. (a == b)
end function vectors_differ
```

Each comparison has an older spelling: `.eq.` for `==`, `.ne.` for `/=`, `.lt.` for `<`, `.le.` for `<=`, `.gt.` for `>` and `.ge.` for `>=`.
Each pair is one operator, so overloading `==` also makes `a .eq. b` work.

For a type with `real` components, think twice before comparing them with `==`: GFortran warns about it with `-Wextra`, since a real from a calculation is rarely exact.
The [Numbers concept][concept-numbers] explains why.

## Defined operators

You can also create a new operator: a name of letters, between two dots, like `.and.`:

```fortran
interface operator(.dot.)
  module procedure dot_vectors
end interface

! ... after contains:

integer function dot_vectors(a, b)
  type(vector), intent(in) :: a, b

  dot_vectors = a%x * b%x + a%y * b%y
end function dot_vectors
```

```fortran
u .dot. v   ! => 11
```

The name is up to 63 letters, with no digits or underscores: `.dot2.` is a compile error.
It cannot be `.true.` or `.false.`, and a name that is already an intrinsic operator, such as `.and.`, is an overload of that operator, not a new one.

Unlike an overloaded intrinsic operator, a defined operator can work on intrinsic types alone: a function of two reals can make `1.0 .avg. 2.0` return `1.5`.
Like any operator, it can be unary, with one argument, or binary, with two.

## Precedence

An overloaded intrinsic operator keeps its usual precedence: `u + v * 2` still multiplies first.

Defined operators have fixed precedences of their own:

- a unary defined operator binds more tightly than any other operator;
- a binary defined operator binds more loosely than any other operator.

So with a unary `.neg.`, `.neg. u + v` is `(.neg. u) + v`.
And `u .dot. v + v` is `u .dot. (v + v)`, not `(u .dot. v) + v`:

```fortran
u .dot. v + v     ! => 22, which is u .dot. vector(6, 8)
(u .dot. v) + 1   ! => 12
```

When in doubt, add parentheses.

## Defined assignment

An `interface assignment(=)` block gives `=` a meaning, for a variable and a value whose types intrinsic assignment does not handle.
Its procedure is a subroutine with two arguments:

- the variable on the left of `=`, with `intent(out)` or `intent(inout)`;
- the value on the right, with `intent(in)`.

```fortran
interface assignment(=)
  module procedure vector_to_array
end interface

! ... after contains:

subroutine vector_to_array(arr, v)
  integer, intent(out) :: arr(2)
  type(vector), intent(in) :: v

  arr = [v%x, v%y]
end subroutine vector_to_array
```

```fortran
integer :: coords(2)

coords = vector(3, 4)   ! coords => [3, 4]
```

So `coords = vector(3, 4)` becomes `call vector_to_array(coords, vector(3, 4))`.

Fortran has no casts or implicit conversions between derived types and other types, as C++ and C# do.
Defined assignment is the nearest it has: a conversion that happens when a value is assigned.
It does not happen when a value is passed as an argument, so a vector still cannot be passed where an array is expected.

For a derived type, a defined assignment from the same type, such as `vector = vector`, replaces intrinsic assignment, which copies every component.
That is rarely needed, but it can, for example, keep a count of copies, or copy only some of the components.
Intrinsic assignment between intrinsic types, such as `integer = real`, cannot be changed.

## What cannot be overloaded

An overload must have at least one operand that the intrinsic operator does not already handle.
So you cannot change what `+` does for two integers, or what `==` does for two strings:

```fortran
interface operator(+)
  module procedure add_integers   ! compile error: Operator interface at (1) conflicts with intrinsic interface
end interface
```

You cannot change the number of operands of an intrinsic operator either: `*` is always binary, and `.not.` always unary.
`+` and `-` can be both, as they are for numbers.

Nor can you overload `%`, which is not an operator, or create operators from other symbols, such as `<>` or `+=`.

## Generic interfaces

An interface block with a name, instead of an operator, makes a *generic* procedure: one name for several *specific* procedures.
Each call goes to the specific procedure whose arguments match.

```fortran
interface describe
  module procedure describe_vector, describe_integer
end interface
```

```fortran
describe(vector(3, 4))   ! calls describe_vector
describe(42)             ! calls describe_integer
```

This is how many intrinsic functions work, as the [Numbers concept][concept-numbers] showed: `abs(-3)` returns an integer and `abs(-2.5d0)` a double precision real.
Operator interfaces are generic in the same way: `operator(-)` above is generic over two specific functions.

The specific procedures must be distinguishable: for each pair, some argument must differ in type, [kind][concept-kinds] or rank, or the procedures must take different numbers of arguments.
Otherwise the generic is a compile error, such as `Ambiguous interfaces in generic interface 'describe' for 'describe_a' at (1) and 'describe_b' at (2)`.
Different argument names are not enough, and nor is a different result type.

### A generic with the type's name

A generic interface can even have the name of a type, and add other ways to build a value:

```fortran
interface vector
  module procedure vector_from_array
end interface

! ... after contains:

function vector_from_array(arr) result(v)
  integer, intent(in) :: arr(2)
  type(vector) :: v

  v = vector(arr(1), arr(2))
end function vector_from_array
```

```fortran
vector([5, 6])   ! => vector(5, 6), from vector_from_array
vector(5, 6)     ! => vector(5, 6), the structure constructor
```

The structure constructor still works, as long as no specific procedure has arguments that match it.
This is often used for a constructor that checks its arguments, or fills in some components itself.

## Operators on arrays

An operator function written for single values does not work on arrays of the type.
Make the function `elemental`, as the [Elemental Procedures concept][concept-elemental-procedures] explains, and the operator then works element by element on arrays too:

```fortran
elemental function add_vectors(a, b) result(c)
  type(vector), intent(in) :: a, b
  type(vector) :: c

  c = vector(a%x + b%x, a%y + b%y)
end function add_vectors
```

```fortran
type(vector) :: path(3)

path = [vector(0, 0), vector(1, 0), vector(1, 1)]
path = path + vector(10, 10)   ! adds vector(10, 10) to each element
```

## Operators bound to a type

A type can also carry its operators with it, as type-bound generics, from the [Type-Bound Procedures concept][concept-type-bound-procedures]:

```fortran
type :: vector
  integer :: x
  integer :: y
contains
  procedure :: add => add_vectors
  generic :: operator(+) => add
end type vector
```

The procedure then has a passed-object argument declared with `class(vector)`.
The operator then goes wherever the type goes.
A `use` statement can bring in only some names from a module, with an `only` list, as in `use vectors, only: vector`.
With an interface block, that list must name the operator too, as in `only: vector, operator(+)`, but a type-bound operator comes with the type.
An extended type, from the [Type Extension concept][concept-type-extension], inherits the operator, and can override the procedure behind it.

## Further reading

- [Fortran-lang: Object-based programming techniques][ref-fortran-object-based], which overloads assignment and constructors
- [Intel Fortran: Defining generic operators][web-intel-generic-operators]
- [Intel Fortran: Defining generic assignment][web-intel-generic-assignment]
- [Intel Fortran: Defining generic names for procedures][web-intel-generic-names]
- [Wikipedia: Operator overloading][wiki-operator-overloading]

[concept-derived-types]: https://exercism.org/tracks/fortran/concepts/derived-types
[concept-elemental-procedures]: https://exercism.org/tracks/fortran/concepts/elemental-procedures
[concept-kinds]: https://exercism.org/tracks/fortran/concepts/kinds
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[concept-type-bound-procedures]: https://exercism.org/tracks/fortran/concepts/type-bound-procedures
[concept-type-extension]: https://exercism.org/tracks/fortran/concepts/type-extension
[ref-fortran-object-based]: https://fortran-lang.org/learn/oop_features_in_fortran/object_based_programming_techniques/
[web-intel-generic-assignment]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/define-generic-assignment.html
[web-intel-generic-names]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/define-generic-names-for-procedures.html
[web-intel-generic-operators]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/define-generic-operators.html
[wiki-operator-overloading]: https://en.wikipedia.org/wiki/Operator_overloading
