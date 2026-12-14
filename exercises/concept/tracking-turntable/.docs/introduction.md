# Introduction

## Complex Numbers

A complex number has a *real part* and an *imaginary part*, written `a + bi`, where `i` is the square root of `-1`.
Fortran has a built-in `complex` type for them, and has had it since the 1960s.

### Declaring complex numbers

A `complex` value holds two reals.

Each type of number comes in *kinds*, which set its precision: `real` and `double precision` are two kinds of real.
The intrinsic function `kind(1d0)` returns the kind of `double precision`.
As with reals, the default `complex` has single precision, so declare it with the kind of `double precision` instead, so that both parts are `double precision`:

```fortran
complex(kind(1d0)) :: z, w
```

A complex constant is written as two numbers in parentheses, the real part first:

```fortran
z = (3d0, 4d0)   ! 3 + 4i
```

### Building a complex number: `cmplx`

The intrinsic function `cmplx(x, y, kind)` builds a complex number from two reals, such as variables:

```fortran
w = cmplx(x, y, kind(1d0))   ! x + yi
```

Always give the kind.
Without it, `cmplx` returns a single-precision `complex`, even from `double precision` arguments, and silently loses digits:

```fortran
cmplx(0.1d0, 0.2d0)              ! => (0.10000000149011612, 0.20000000298023224)
cmplx(0.1d0, 0.2d0, kind(1d0))   ! => (0.1d0, 0.2d0)
```

GFortran warns about this with `Conversion from REAL(8) to default-kind COMPLEX(4) ... might lose precision`.

### Taking it apart

```fortran
z = (3d0, 4d0)

real(z)    ! => 3.0d0, the real part
aimag(z)   ! => 4.0d0, the imaginary part
abs(z)     ! => 5.0d0, the distance from 0: sqrt(3**2 + 4**2)
conjg(z)   ! => (3.0d0, -4.0d0), the complex conjugate
```

`real` and `aimag` return reals of the same kind as `z`.

### Arithmetic

The usual operators work on complex numbers, and mix freely with reals and integers:

```fortran
(3d0, 4d0) + (1d0, 2d0)   ! => (4.0d0, 6.0d0)
(3d0, 4d0) * (1d0, 2d0)   ! => (-5.0d0, 10.0d0)
(3d0, 4d0) * 2            ! => (6.0d0, 8.0d0)
```

So do many intrinsic functions, such as `sqrt` and `exp`:

```fortran
sqrt((-1d0, 0d0))   ! => (0.0d0, 1.0d0), which is i
```

Comparing two complex numbers with `==` works, but the results of calculations are rarely exact, as the [Numbers concept][concept-numbers] explains for reals.

### The complex plane and polar form

A complex number `x + yi` can stand for the point `(x, y)` in a plane.
The point can also be described by its *polar form*: its distance `r` from the origin, and the angle `θ` from the positive `x` axis, in radians.

- `abs(z)` gives `r`.
- `atan2(aimag(z), real(z))` gives `θ`, between `-π` and `π`.
  `atan2(y, x)` is the angle of the point `(x, y)`, and, unlike `atan(y / x)`, it gives the right quadrant.
- In the other direction, the number with distance `r` and angle `θ` is `r * (cos(θ) + i sin(θ))`, which is also `r * exp(iθ)`.

Fortran's intrinsic functions include `sin`, `cos` and `acos`, which work in radians, and `exp`.
Fortran has no constant for `π`, but `acos(-1d0)` computes it.

Multiplying by a complex number with a distance of `1` and an angle `θ` rotates a point by `θ` around the origin:

```fortran
(1d0, 0d0) * (0d0, 1d0)   ! => (0.0d0, 1.0d0): multiplying by i rotates by a quarter turn
```

Multiplying by a positive real number `k` keeps the angle, and multiplies the distance from the origin by `k`.

[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
