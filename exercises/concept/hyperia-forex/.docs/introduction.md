# Introduction

## Operator Overloading

The [Derived Types concept][concept-derived-types] showed that `+`, `==` and the other operators do not work on a derived type.
*Operator overloading* lets them work: an `interface` block tells the compiler which of your functions to call for an operator.

The examples below use this type:

```fortran
type :: vector
  integer :: x
  integer :: y
end type vector
```

### Overloading an operator

An `interface operator(...)` block goes in the module, before `contains`, next to the type.
It lists the functions that the operator can call: `module procedure` names a function defined in the same module, after `contains`.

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

Now `u + v` calls `add_vectors(u, v)`:

```fortran
type(vector) :: u, v, w

u = vector(1, 2)
v = vector(3, 4)
w = u + v   ! => vector(4, 6)
```

The procedure must be a function, and its arguments must be `intent(in)`.
A binary operator, such as `+`, takes two arguments: the left operand is the first argument and the right operand is the second.
A unary operator, such as the minus sign in `-v`, takes one.

The operator keeps its usual precedence, so `u + v * 2` multiplies first, as it does with numbers.

### Operands of different types

The two operands do not need to have the same type.
To multiply a vector by an integer, write a function that takes a vector and an integer:

```fortran
interface operator(*)
  module procedure scale_vector
end interface

! ... after contains:

function scale_vector(v, k) result(c)
  type(vector), intent(in) :: v
  integer, intent(in) :: k
  type(vector) :: c

  c = vector(k * v%x, k * v%y)
end function scale_vector
```

Now `v * 2` works, but `2 * v` is a compile error, since the arguments are in the other order.
If both should work, write a second function with the integer first, and list both in the block, separated by a comma: `module procedure scale_vector, scale_vector_left`.
The compiler picks the one whose arguments match the operands.

### Comparison operators

A comparison is a function that returns a `logical`:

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

Each operator needs its own block.
Defining `==` does not define `/=`, and defining `<` does not define `>`: without their own blocks, `u /= v` and `u > v` are compile errors.
A function for `/=` can use the `==` already defined, as in `.not. (a == b)`.

### New operators

You can also make up an operator: a name of letters between two dots, like the `.and.` and `.not.` of the [Booleans concept][concept-booleans]:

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

A new binary operator has the lowest precedence of all, so add parentheses when you mix it with other operators: `(u .dot. v) + 1`.

### Defined assignment

Intrinsic assignment works between numbers, between strings, and between two values of the same derived type.
An `interface assignment(=)` block makes `=` work for other pairs, such as an integer array on the left and a vector on the right.
Its procedure is a subroutine with two arguments: the variable on the left, with `intent(out)` (or `intent(inout)`), then the value on the right, with `intent(in)`.

This one copies a vector into an array of two integers:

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

### Generic interfaces

An interface block with a name, instead of an operator, makes a *generic* procedure: one name for several procedures, which the compiler chooses between by the types of the arguments.
Intrinsic functions already work like this: `abs(-3)` returns an integer, and `abs(-2.5d0)` a double precision real.

```fortran
interface describe
  module procedure describe_vector, describe_integer
end interface
```

Now `describe(v)` calls `describe_vector` and `describe(42)` calls `describe_integer`.
Both return a string, so `describe` does too.
The procedures must differ in the types, or number, of their arguments, so that every call matches only one of them.

[concept-booleans]: https://exercism.org/tracks/fortran/concepts/booleans
[concept-derived-types]: https://exercism.org/tracks/fortran/concepts/derived-types
