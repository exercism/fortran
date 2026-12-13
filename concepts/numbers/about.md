# About

Fortran was designed for numerical work: its name comes from "FORmula TRANslation".
It has three main numeric types: `integer` for whole numbers, and `real` and `double precision` for [floating-point][wiki-floating-point] numbers.
A fourth, `complex`, has its own [Complex Numbers concept][concept-complex-numbers].

## Integers

An `integer` is a whole number, positive, negative or zero, written without a decimal point:

```fortran
integer :: count
integer, parameter :: answer = 42

count = -7
```

Fortran has no digit separators: `1_000` does not mean one thousand, and is an error.
The underscore introduces a *kind*, which the [Kinds concept][concept-kinds] explains.

The default `integer` has 32 bits on every common compiler, so it holds values from -2147483648 to 2147483647.
`huge(0)` gives the largest value, 2147483647.

A literal that does not fit is a compile error:

```text
Error: Integer too big for its kind at (1)
```

But arithmetic that goes past the limit at run time is not checked.
The standard does not say what happens, and with GFortran, the value usually wraps round to a large negative number.
The [Kinds concept][concept-kinds] shows how to declare integers with more bits.

## Floating-point numbers

A literal with a decimal point, or an exponent, is a floating-point number.
Fortran has two types for them: `real` and `double precision`.

| Type               | Bits | Significant digits | Largest value | Literals                   |
| ------------------ | ---- | ------------------ | ------------- | -------------------------- |
| `real`             | 32   | about 7            | about 3.4e38  | `1.5`, `2.0`, `1.5e3`      |
| `double precision` | 64   | about 15 to 16     | about 1.8e308 | `1.5d0`, `2.0d0`, `1.5d3`  |

The exponent letter sets the type: `e` gives a `real` and `d` gives a `double precision`.
So `1.5e3` and `1.5d3` both mean 1.5 × 10³, which is 1500, but with different precision.
A literal with no exponent, such as `1.5`, is a `real`.

```fortran
double precision :: rate

rate = 1.5d0
```

In this syllabus, a result written with `d0`, such as `! => 1.5d0`, is a `double precision`.

`double precision` is the usual choice for calculations, as `real` is not precise enough for many of them.
The [Kinds concept][concept-kinds] shows the modern way to choose a precision, with names such as `real64`.

### Pitfall: a `real` literal in a `double precision` variable

A literal without `d` is a `real`, with only about 7 significant digits, even when it is assigned to a `double precision` variable:

```fortran
double precision :: x

x = 0.1    ! => 0.10000000149011612d0
x = 0.1d0  ! => 0.10000000000000001d0
```

The compiler converts the `real` value to `double precision` without a warning, but the digits it lost cannot come back.
Always write `d0` on literals that go into `double precision` calculations.

### Floating-point numbers are approximate

Most decimal fractions, such as `0.1`, cannot be stored exactly in binary, so floating-point arithmetic often has small rounding errors.
The last line here uses `==`, from the [Conditionals concept][concept-conditionals], which compares two numbers:

```fortran
0.1d0 + 0.2d0           ! => 0.30000000000000004d0
0.1d0 + 0.2d0 == 0.3d0  ! => .false.
```

Comparing floating-point numbers for exact equality is therefore unreliable.
Instead, check that their difference is smaller than some tolerance:

```fortran
abs((0.1d0 + 0.2d0) - 0.3d0) < 1d-12  ! => .true.
```

This is not special to Fortran: C, Java, JavaScript and Python all give the same results for the same calculations, as their usual floating-point type is the same as `double precision`.
The [floating-point guide][web-floating-point-guide] explains why.

Dividing a floating-point number by zero at run time does not stop the program.
It gives a special value, infinity, and the square root of a negative number gives NaN ("not a number").
`print *` shows them as `Infinity` and `NaN`.

## Arithmetic

Fortran has five arithmetic operators:

| Operator | Meaning        |
| -------- | -------------- |
| `+`      | addition       |
| `-`      | subtraction    |
| `*`      | multiplication |
| `/`      | division       |
| `**`     | exponentiation |

`**` is applied first, then `*` and `/`, then `+` and `-`.
Operators of the same precedence are applied from left to right, except `**`, which is applied from right to left:

```fortran
2 + 3 * 4    ! => 14
2 ** 3 ** 2  ! => 512, the same as 2 ** (3 ** 2)
-2 ** 2      ! => -4, the same as -(2 ** 2)
```

### Integer division

Dividing one integer by another gives an integer: the fractional part is dropped, rounding towards zero.

```fortran
7 / 2   ! => 3
-7 / 2  ! => -3
```

This is the same as `/` on integers in C and Java.
Python's `//` rounds down instead, so `-7 // 2` is `-4`, and JavaScript's `/` gives `-3.5`.

Integer division is a common source of bugs, especially as `/` is applied from left to right:

```fortran
1 / 2 * 10.0d0  ! => 0.0d0, since 1 / 2 is 0
10.0d0 * 1 / 2  ! => 5.0d0
```

When both numbers are constants, GFortran warns about this:

```text
Warning: Integer division truncated to constant '0' at (1) [-Winteger-division]
```

With variables, it cannot.

### Mixed arithmetic

When an operator combines an `integer` with a floating-point number, the integer is converted first, and the result is floating-point.
A `real` combined with a `double precision` gives a `double precision`.

```fortran
7 / 2.0d0     ! => 3.5d0
3 + 0.5d0     ! => 3.5d0
1.0 + 0.5d0   ! => 1.5d0
```

Converting the `real` to `double precision` cannot restore lost digits, as in the pitfall above.

### Exponentiation

`**` raises a number to a power.
With an integer exponent, the base can be any number.
With a floating-point exponent, the base must not be negative: for constants, that is a compile error, and at run time the result is NaN.

```fortran
2 ** 10         ! => 1024
2.0d0 ** 0.5d0  ! => 1.4142135623730951d0
2.0d0 ** (-1)   ! => 0.5d0
2 ** (-1)       ! => 0, since 1 / 2 is 0 in integer division
```

A negative exponent must be in parentheses: in standard Fortran, two operators cannot follow each other, so `2 ** -1` is an error.

### Assignment converts

Assigning a value to a variable of another numeric type converts it to that type.
A floating-point number assigned to an `integer` loses its fractional part, rounding towards zero:

```fortran
integer :: n
double precision :: x

x = 3      ! => 3.0d0
n = 2.7d0  ! => 2
```

GFortran warns about the second, since information is lost:

```text
Warning: Change of value in conversion from 'REAL(8)' to 'INTEGER(4)' at (1) [-Wconversion]
```

`REAL(8)` is GFortran's name for `double precision`, and `INTEGER(4)` for the default `integer`: the number is the kind.
Make such conversions explicit with the functions below.

## Built-in functions

Fortran has many built-in numeric functions, which it calls [intrinsic procedures][ref-gfortran-intrinsics].
Many of them are *generic*: they work with more than one type, and their result has the type of their arguments.

### Conversion

| Function      | Result                                            | `2.7d0` | `-2.7d0` | `2.5d0` |
| ------------- | ------------------------------------------------- | ------- | -------- | ------- |
| `int(x)`      | integer, dropping the fractional part             | `2`     | `-2`     | `2`     |
| `nint(x)`     | nearest integer, with halves rounded away from 0  | `3`     | `-3`     | `3`     |
| `floor(x)`    | the largest integer not greater than `x`          | `2`     | `-3`     | `2`     |
| `ceiling(x)`  | the smallest integer not less than `x`            | `3`     | `-2`     | `3`     |

All four return an `integer`.
Python's `math.floor` and `math.ceil` also return an integer, but in C, Java and JavaScript, `floor` and `ceil` return a floating-point number.

`real(n)` converts a number to `real`, and `dble(n)` to `double precision`:

```fortran
dble(7) / 2  ! => 3.5d0
real(7) / 2  ! => 3.5, a real
```

Two more functions round without converting to an integer: `aint(x)` drops the fractional part, and `anint(x)` rounds to the nearest whole number, so `aint(2.7d0)` is `2.0d0`.

These conversions can overflow: `floor(1d10)` does not fit in an `integer`.
For a constant, that is a compile error; at run time, the result is meaningless.

### `mod` and `modulo`

Both give the remainder after division, but differ when an argument is negative:

- `mod(a, p)` has the sign of `a`, like `%` in C, Java and JavaScript.
- `modulo(a, p)` has the sign of `p`, like `%` in Python.

```fortran
mod(7, 3)      ! => 1
mod(-7, 3)     ! => -1
modulo(-7, 3)  ! => 2
modulo(7, -3)  ! => -2
```

When both arguments are positive, they give the same result.

Both work with floating-point numbers too:

```fortran
mod(7.5d0, 2.0d0)  ! => 1.5d0
```

But both arguments must have the same type, so `mod(7.5d0, 2)` is a compile error:

```text
Error: 'a' and 'p' arguments of 'mod' intrinsic at (1) must have the same type
```

Convert one of them first, as in `mod(7.5d0, dble(2))`.

### `abs`, `min`, `max` and `sqrt`

```fortran
abs(-3)                ! => 3
abs(-2.5d0)            ! => 2.5d0
min(3, 1, 2)           ! => 1
max(1.5d0, 2.0d0)      ! => 2.0d0
sqrt(16.0d0)           ! => 4.0d0
```

- `abs` works with any numeric type.
- `min` and `max` take two or more arguments, which must all have the same type and kind: `min(1, 2.0d0)` is a compile error.
- `sqrt` works only with floating-point (and complex) numbers: `sqrt(16)` is a compile error, so write `sqrt(16.0d0)`, or `sqrt(dble(n))`.

### Other functions

Fortran also has the usual mathematical functions, such as `exp`, `log`, `log10`, `sin`, `cos` and `atan2`, among the [intrinsic procedures][ref-gfortran-intrinsics].
Like `sqrt`, they need floating-point arguments.

## Printing numbers

`print *` chooses its own layout, and shows `double precision` numbers with all their digits:

```fortran
print *, 7 / 2.0d0  ! prints 3.5000000000000000
```

The [String Formatting concept][concept-string-formatting] shows how to choose the layout yourself.

[concept-complex-numbers]: https://exercism.org/tracks/fortran/concepts/complex-numbers
[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[concept-kinds]: https://exercism.org/tracks/fortran/concepts/kinds
[concept-string-formatting]: https://exercism.org/tracks/fortran/concepts/string-formatting
[ref-gfortran-intrinsics]: https://gcc.gnu.org/onlinedocs/gfortran/Intrinsic-Procedures.html
[web-floating-point-guide]: https://floating-point-gui.de/
[wiki-floating-point]: https://en.wikipedia.org/wiki/Floating-point_arithmetic
