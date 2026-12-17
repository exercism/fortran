# Introduction

## Kinds

Each of Fortran's number types comes in several *kinds*, which differ in size: how large a number they can hold, and, for reals, how many digits they keep.
The kind is a number, in parentheses after the type.

```fortran
integer(4) :: small    ! GFortran's default integer, 32 bits
integer(8) :: big      ! 64 bits
```

The kind numbers themselves are up to each compiler, so do not write them as literal numbers like this.
Give them names instead.

### Named kinds: `iso_fortran_env`

The intrinsic module `iso_fortran_env` names the kinds by their size in bits.
A module comes with the compiler when it is *intrinsic*, as this one is.
A `use` statement gives a module or program access to the names in another module, and goes before `implicit none`; `only` limits it to the names listed:

```fortran
module bank
  use, intrinsic :: iso_fortran_env, only: int64, real32, real64
  implicit none

  integer(int64) :: population   ! a 64-bit integer
  real(real32) :: rate           ! a 32-bit real, about 7 digits
  real(real64) :: balance        ! a 64-bit real, about 15 digits, the same as double precision
end module bank
```

The default `integer` is `int32` on every common compiler, and the default `real` is `real32`.

### Literals with a kind

A literal takes a kind after an underscore:

```fortran
population = 8000000000_int64   ! too big for a default integer
balance = 0.1_real64            ! 0.1 to about 15 digits
```

Without the suffix, `8000000000` is a default integer, and too big for one, so it is a compile error.
And `0.1` is a default `real`, which keeps only about 7 digits even when it is assigned to a `real64` variable, as the [Numbers concept][concept-numbers] showed for `double precision`.

### Choosing a kind by what it must hold

`selected_int_kind(r)` returns the kind of the smallest integer that can hold every number with `r` decimal digits.
`selected_real_kind(p, r)` returns the kind of the smallest real with at least `p` significant digits and exponents up to `r`:

```fortran
integer, parameter :: big_int = selected_int_kind(18)          ! the same as int64 on GFortran
integer, parameter :: precise = selected_real_kind(15, 307)    ! the same as real64 on GFortran

real(precise) :: total
```

A named constant, with the `parameter` attribute from the [Basics concept][concept-basics], keeps the kind in one place.

### Limits: `huge`, `tiny` and `epsilon`

These intrinsic functions describe the kind of their argument; its value does not matter.
`e38` means "times 10 to the power 38", as `d` does in a `double precision` literal:

```fortran
huge(0)              ! => 2147483647, the largest default integer
huge(0_int64)        ! => 9223372036854775807
huge(1.0_real32)     ! => 3.40282347e38, the largest real32
tiny(1.0_real32)     ! => 1.17549435e-38, the smallest positive normal real32
epsilon(1.0_real32)  ! => 1.19209290e-07, the gap between 1 and the next real32
```

`precision` and `range` give the number of significant decimal digits and the decimal exponent range of a real kind, the two numbers that `selected_real_kind` asks for:

```fortran
precision(1.0_real64)  ! => 15
range(1.0_real64)      ! => 307
```

### Overflow

When a calculation in a running program gives a result too big for its kind, GFortran does not stop the program or report an error:

- an integer result *wraps around*, and gives a wrong number, often negative;
- a real result becomes *infinity*, which the `f0.2` edit descriptor writes as `Inf`.

```fortran
integer :: n
real(real32) :: x

n = huge(n)
n + 1        ! a wrong answer, such as -2147483648
x = huge(x)
x * 2        ! => Infinity
```

Only a calculation on constants, such as `huge(0) + 1`, is caught, at compile time, with the error `Arithmetic overflow`.

So when a product might be too big, check before multiplying.
For positive numbers, `a * b` fits if `a` is no larger than `huge(a) / b`:

```fortran
if (a > huge(a) / b) then
  ! a * b would overflow
end if
```

For integers, `huge(a) / b` drops the remainder, as the [Numbers concept][concept-numbers] explains, but the test is still exact: `a * b` fits exactly when `a` is not greater than it.
For reals, the division rounds, so the test can be wrong for a product very close to the limit.

### Mixing kinds

Arithmetic on two kinds converts the smaller one to the larger, as for `integer` and `double precision` in the [Numbers concept][concept-numbers].
`int(x, kind)` and `real(x, kind)` convert a value to a kind explicitly:

```fortran
int(42, int64)       ! 42 as a 64-bit integer
real(7, real64)      ! => 7.0, as a 64-bit real
```

Arguments are not converted: an argument must have exactly the kind that the procedure declares, so passing `21` to an `integer(int64)` argument is a compile error, and `21_int64` is correct.

The edit descriptors of the [String Formatting concept][concept-string-formatting], such as `i0` and `f0.2`, work for every kind.

[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[concept-string-formatting]: https://exercism.org/tracks/fortran/concepts/string-formatting
