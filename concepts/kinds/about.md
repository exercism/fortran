# About

Each intrinsic type of Fortran, `integer`, `real`, `complex`, `logical` and `character`, comes in one or more *kinds*.
For numbers, the kind sets the size: how large a number can be, and, for reals, how many significant digits it keeps.

Other languages give each size its own type name: C has `short`, `int`, `long`, `float` and `double`, Java has `byte`, `short`, `int` and `long`, and Julia has `Int8` to `Int128`.
Fortran has one name per type, and a *kind parameter* in parentheses:

```fortran
integer(8) :: big
```

## Kind numbers belong to the compiler

A kind is an integer, but the standard does not say which integers.
GFortran, like most compilers, uses the number of bytes: `integer(4)` is 32 bits and `integer(8)` is 64 bits.
Other compilers have used other numbers, so `integer(8)` is not portable, and a literal kind number is best avoided.

These numbers appear in GFortran's messages, such as `Type mismatch in argument 'n' at (1); passed INTEGER(4) to INTEGER(8)`, and in `REAL(8)`, GFortran's name for `double precision`.

The intrinsic function `kind(x)` returns the kind of `x`: `kind(0)` is the default integer kind, and `kind(1d0)` the kind of `double precision`.

## `iso_fortran_env`

The intrinsic module `iso_fortran_env` has, since Fortran 2008, names for the kinds by their size in bits:

| Name                                 | Type                          |
| ------------------------------------ | ----------------------------- |
| `int8`, `int16`, `int32`, `int64`    | integers of 8 to 64 bits      |
| `real32`, `real64`, `real128`        | reals of 32, 64 and 128 bits  |

```fortran
use, intrinsic :: iso_fortran_env, only: int64, real64
```

The `intrinsic` keyword says that the module comes with the compiler, rather than from your own code; `only` brings in just the names listed.

On every common compiler, the default `integer` is `int32`, the default `real` is `real32`, and `double precision` is `real64`.
`real128`, quadruple precision with about 33 digits, is available in GFortran on common hardware, but it is computed in software, and is much slower.
A name is negative if the compiler has no such kind.

Many programs define their own short name for the real kind they use everywhere:

```fortran
integer, parameter :: dp = real64

real(dp) :: x
x = 1.5_dp
```

## Literals

A literal takes a kind after an underscore, as a number or a named constant: `42_int64`, `1.5_real64`, `1.5_dp`.
The `d` exponent of the [Numbers concept][concept-numbers], as in `1.5d0`, is the older way to write a `double precision` literal.

The suffix matters.
A literal without one has the default kind, whatever it is assigned to:

```fortran
real(real64) :: b

b = 0.1          ! b => 0.10000000149011612: 0.1 as a real32, then converted
b = 0.1_real64   ! b => 0.10000000000000001, as close to 0.1 as a real64 gets
```

GFortran does not warn about the first line, even with `-Wall -Wextra`.

An integer literal too large for its kind is a compile error: `8000000000` is `Integer too big for its kind`, but `8000000000_int64` is fine.

## Choosing a kind by what it must hold

Instead of a size, a program can ask for what it needs:

- `selected_int_kind(r)`: the smallest integer kind that holds every number from `-10**r` to `10**r`, exclusive;
- `selected_real_kind(p, r)`: the smallest real kind with at least `p` significant decimal digits and a decimal exponent range of at least `r`.

```fortran
integer, parameter :: big_int = selected_int_kind(18)          ! int64 on GFortran
integer, parameter :: precise = selected_real_kind(15, 307)    ! real64 on GFortran
```

Both return a negative number if no kind is good enough: `selected_real_kind(40)` is `-1` with GFortran, and a declaration with that kind is a compile error.

## Limits of a kind

These intrinsic functions describe the kind of their argument, and ignore its value:

| Function       | Returns                                                                     |
| -------------- | --------------------------------------------------------------------------- |
| `huge(x)`      | the largest value                                                           |
| `tiny(x)`      | the smallest positive normal real                                           |
| `epsilon(x)`   | the gap between `1` and the next larger real                                |
| `precision(x)` | the number of significant decimal digits of a real                          |
| `range(x)`     | the decimal exponent range                                                  |
| `digits(x)`    | the number of significant binary digits                                     |

```fortran
huge(0_int64)          ! => 9223372036854775807
huge(1.0_real64)       ! => 1.7976931348623157e308
epsilon(1.0_real64)    ! => 2.2204460492503131e-16
precision(1.0_real32)  ! => 6
```

`precision` gives 6 for `real32`, although such a number is often said to have about 7 digits: every number with 6 digits survives being stored, but only some with 7 do.

`epsilon` explains why reals are rarely exact: two `real32` numbers closer than about one part in ten million are the same number.
So `1e8_real32 + 1` equals `1e8_real32`.

## Overflow

When an integer result is too large for its kind, the standard says the program is wrong, but does not say what happens.
For reals, it leaves the result to the hardware, which follows the IEEE 754 standard on every common computer.
In practice, with GFortran and most other compilers:

- an integer result *wraps around*, from the largest values to the most negative, and the program carries on with a wrong answer;
- a real result becomes *infinity*, which `print` shows as `Infinity` and `f0.2` writes as `Inf`, and calculations with it give infinity or NaN, "not a number".

Only overflow in a constant expression, such as `huge(0) + 1`, is caught, at compile time.

Unlike C#'s `checked` or Rust's debug builds, standard Fortran has no way to make integer overflow an error.
GFortran has options for testing: `-ftrapv` stops the program at integer overflow, `-fsanitize=signed-integer-overflow` reports it and carries on, and `-ffpe-trap=overflow` stops the program at real overflow.

So check before an operation that might overflow.
For positive integers or reals, `a * b` fits if `a <= huge(a) / b`, and `a + b` fits if `a <= huge(a) - b`.
For reals, both tests are only approximate very close to the limit, since the division and the subtraction round.

For reals, the intrinsic module `ieee_arithmetic`, from Fortran 2003, can also test a result afterwards: `ieee_is_finite(x)` is `.false.` for infinity and NaN.

## Mixing kinds

In arithmetic, a value of a smaller kind is converted to the larger kind of the other operand, so `1_int32 + 1_int64` is an `int64`, and `1.0_real32 * 1.0_real64` a `real64`.
The conversion happens operation by operation, though: in `big = n * m`, with `n` and `m` default integers and `big` an `int64`, the product is computed, and may overflow, as a default integer before it is converted.
Convert first: `big = int(n, int64) * m`.

`int(x, kind)`, `real(x, kind)` and `cmplx(x, y, kind)`, from the [Complex Numbers concept][concept-complex-numbers], convert to a given kind.

An argument must have the same kind as the dummy argument it is passed to: passing `21` to an `integer(int64)` argument is a compile error, so write `21_int64`.

## Kinds of `logical` and `character`

`logical` and `character` have kinds too.
GFortran stores the default `logical` in 4 bytes, and has smaller kinds, such as `logical(1)`.
`character` kinds select a character set: `selected_char_kind('ISO_10646')` gives a Unicode kind, where the compiler supports one.
Most programs never need either.

## Further reading

- [GNU Fortran: ISO_FORTRAN_ENV][ref-gfortran-iso-fortran-env]
- [GNU Fortran: SELECTED_REAL_KIND][ref-gfortran-selected-real-kind]
- [GNU Fortran: HUGE][ref-gfortran-huge]
- [GNU Fortran: EPSILON][ref-gfortran-epsilon]
- [Fortran-lang: Variables and kinds][ref-fortran-variables]
- [Wikipedia: Integer overflow][wiki-integer-overflow]

[concept-complex-numbers]: https://exercism.org/tracks/fortran/concepts/complex-numbers
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[ref-fortran-variables]: https://fortran-lang.org/learn/quickstart/variables/
[ref-gfortran-epsilon]: https://gcc.gnu.org/onlinedocs/gfortran/EPSILON.html
[ref-gfortran-huge]: https://gcc.gnu.org/onlinedocs/gfortran/HUGE.html
[ref-gfortran-iso-fortran-env]: https://gcc.gnu.org/onlinedocs/gfortran/ISO_005fFORTRAN_005fENV.html
[ref-gfortran-selected-real-kind]: https://gcc.gnu.org/onlinedocs/gfortran/SELECTED_005fREAL_005fKIND.html
[wiki-integer-overflow]: https://en.wikipedia.org/wiki/Integer_overflow
