# Introduction

## Numbers

### Numeric types

Fortran has three main numeric types:

- `integer`, for whole numbers such as `42` and `-7`;
- `real`, for floating-point numbers with about 7 significant digits;
- `double precision`, for floating-point numbers with about 15 significant digits.

An `integer` holds values up to 2147483647, or down to -2147483648.
A calculation that goes past these limits gives a wrong result, usually without an error.

`double precision` is the usual choice for calculations, and the one this track uses.
Its literals end in `d` and a power of ten: `1.5d0` means 1.5 × 10⁰, which is 1.5, and `2.5d3` means 2.5 × 10³, which is 2500.
In this syllabus, a result written with `d0`, such as `! => 1.5d0`, is a `double precision`.

```fortran
double precision :: rate

rate = 1.5d0
```

A literal without `d`, such as `0.1`, is a `real`.
It keeps only about 7 significant digits, even when it is assigned to a `double precision` variable:

```fortran
rate = 0.1    ! => 0.10000000149011612d0
rate = 0.1d0  ! => 0.10000000000000001d0
```

Neither is exactly 0.1, since most decimal fractions cannot be stored exactly in binary, but `0.1d0` is correct to about 15 digits.
So always write `d0` on literals in `double precision` calculations.

### Arithmetic

As well as `+`, `-` and `*`, Fortran has `/` for division and `**` for raising to a power.
`**` is applied before `*` and `/`, which are applied before `+` and `-`.
`*` and `/` have the same precedence, so they are applied from left to right, and so are `+` and `-`.

```fortran
2 ** 10        ! => 1024
1.5d0 * 2      ! => 3.0d0
2 + 3 ** 2     ! => 11
```

When an operator combines an `integer` with a `double precision`, the integer is converted first, and the result is `double precision`.

Dividing one integer by another gives an integer, dropping any fractional part:

```fortran
7 / 2       ! => 3
7 / 2.0d0   ! => 3.5d0
```

Watch out for this, as `/` is applied from left to right: `1 / 2 * 10.0d0` is `0.0d0`, since `1 / 2` is `0`.

### Conversions

Fortran has many built-in functions, which are always available, without importing anything.
Its documentation calls them *intrinsic* functions, and this syllabus uses both words.

These convert a floating-point number to an `integer`:

```fortran
int(2.7d0)      ! => 2, dropping the fractional part
nint(2.7d0)     ! => 3, the nearest integer
floor(2.7d0)    ! => 2, rounding down
ceiling(2.2d0)  ! => 3, rounding up
```

`int` and `floor` differ for negative numbers: `int(-2.7d0)` is `-2`, but `floor(-2.7d0)` is `-3`.

Assigning a floating-point number to an `integer` variable drops the fractional part too, but the compiler gives a warning, so use one of these functions to show what you mean.

In the other direction, `dble(n)` converts a number to `double precision`, and `real(n)` to `real`:

```fortran
dble(7) / 2  ! => 3.5d0
```

### Remainders

`mod(a, p)` is the remainder when `a` is divided by `p`.
It works with floating-point numbers too, but both arguments must have the same type.

```fortran
mod(17, 5)          ! => 2
mod(7.5d0, 2.0d0)   ! => 1.5d0
mod(7.5d0, dble(2)) ! => 1.5d0
```

`modulo(a, p)` gives the same result when both arguments are positive.
They differ for negative numbers: `mod(-7, 3)` is `-1`, but `modulo(-7, 3)` is `2`.

### More functions

```fortran
abs(-2.5d0)          ! => 2.5d0
min(3, 1, 2)         ! => 1
max(1.5d0, 2.0d0)    ! => 2.0d0
sqrt(16.0d0)         ! => 4.0d0
```

The arguments of `min` and `max` must all have the same type, and `sqrt` needs a floating-point argument: `sqrt(16)` is a compile error.
