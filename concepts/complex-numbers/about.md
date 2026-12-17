# About

A complex number has a *real part* and an *imaginary part*, written `a + bi`, where `i` is the square root of `-1`.
Complex numbers are everywhere in science and engineering: in electrical circuits, signal processing and Fourier transforms, quantum mechanics, fluid flow, and fractals such as the Mandelbrot set.

Fortran has had a built-in `complex` type since FORTRAN IV, in the early 1960s.
Python, Julia and C (since C99) also have complex numbers built in; Java and JavaScript do not.

## Declaring complex numbers

A `complex` value holds two reals of the same kind.
The default `complex` has default `real` parts, which have single precision.
For double precision, give the kind of `double precision`, `kind(1d0)`:

```fortran
complex :: s                   ! two default reals
complex(kind(1d0)) :: z        ! two double precision reals
```

The [Kinds concept][concept-kinds] shows other ways to name a kind, such as `real64` from the `iso_fortran_env` module.

`double complex` is a common extension, which GFortran accepts by default, but it is not standard Fortran, and `-std=f2008` rejects it.

## Complex constants

A complex constant is two numbers, separated by a comma, in parentheses:

```fortran
(3d0, 4d0)     ! double precision: 3 + 4i
(1.5, -2.0)    ! default kind
(1, 2)         ! integers are allowed, and give the default kind
(1.5d0, 2)     ! the kind is that of the more precise part: double precision
```

Only constants can be written this way: `(x, y)` with variables is a syntax error.
For variables, use `cmplx`.

## `cmplx`

`cmplx(x, y, kind)` builds a complex number with real part `x` and imaginary part `y`:

```fortran
cmplx(x, y, kind(1d0))
cmplx(x, kind=kind(1d0))   ! imaginary part 0
```

In the second line, `kind=` names the argument, a keyword argument from the [Optional Arguments concept][concept-optional-arguments], since `y` is left out.

The kind matters.
For historical reasons, `cmplx` without a `kind` always returns a default `complex`, whatever the kind of its arguments:

```fortran
z = cmplx(0.1d0, 0.2d0)              ! z => (0.10000000149011612d0, 0.20000000298023224d0)
z = cmplx(0.1d0, 0.2d0, kind(1d0))   ! z => (0.1d0, 0.2d0)
```

GFortran warns about the first line with `-Wall`, but many compilers do not, and the lost precision can be hard to track down.

Assigning a real or an integer to a complex variable converts it, with an imaginary part of `0`: after `z = 5d0`, `z` is `(5d0, 0d0)`.

## Parts and properties

| Function          | Returns                                                        |
| ----------------- | -------------------------------------------------------------- |
| `real(z)`         | the real part, of the same kind as `z`                         |
| `aimag(z)`        | the imaginary part, of the same kind as `z`                    |
| `abs(z)`          | the modulus, `sqrt(real(z)**2 + aimag(z)**2)`                  |
| `conjg(z)`        | the complex conjugate, with the sign of the imaginary part flipped |

```fortran
z = (3d0, 4d0)

real(z)    ! => 3.0d0
aimag(z)   ! => 4.0d0
abs(z)     ! => 5.0d0
conjg(z)   ! => (3.0d0, -4.0d0)
```

`real(z, kind)` converts the real part to another kind.
`imag`, a common name in other languages, is not a Fortran intrinsic: Fortran calls it `aimag`.

Fortran 2008 adds the *part designators* `%re` and `%im`, which read or change one part of a complex variable:

```fortran
z%re        ! => 3.0d0
z%im = -1d0 ! z is now (3.0d0, -1.0d0)
```

They also work on arrays: for an array `zs` of complex numbers, `zs%re` is a real array of their real parts.

## Arithmetic and functions

`+`, `-`, `*`, `/` and `**` work on complex numbers, and mix with reals and integers, which are converted:

```fortran
(3d0, 4d0) + (1d0, 2d0)   ! => (4.0d0, 6.0d0)
(3d0, 4d0) * (1d0, 2d0)   ! => (-5.0d0, 10.0d0)
(3d0, 4d0) / (1d0, 2d0)   ! => (2.2d0, -0.4d0)
(0d0, 1d0)**2             ! => (-1.0d0, 0.0d0)
```

Many intrinsic functions accept complex arguments and return complex results: `sqrt`, `exp`, `log`, `sin`, `cos`, `tan`, and others.
Each returns the *principal value*, where there is a choice:

```fortran
sqrt((-1d0, 0d0))   ! => (0.0d0, 1.0d0)
log((-1d0, 0d0))    ! => (0.0d0, 3.14159...), which is iπ
```

## Comparing

Only `==` and `/=` work on complex numbers.
Complex numbers have no natural order, so `<` and the other ordering comparisons are a compile error: `COMPLEX quantities cannot be compared`.

As with reals, `==` on the results of calculations is unreliable, and GFortran warns about it with `-Wall`.
Compare the distance between them instead: `abs(z - w) < 1d-12`.

## Polar form and rotations

A complex number `x + yi` is also the point `(x, y)` in the plane, and can be described in *polar form*, by its distance `r` from the origin and its angle `θ` from the positive `x` axis:

```fortran
r = abs(z)
theta = atan2(aimag(z), real(z))
```

`atan2(y, x)` returns the angle of the point `(x, y)`, between `-π` and `π`.
Unlike `atan(y / x)`, it knows which quadrant the point is in, and works when `x` is `0`.
For a point on the negative `x` axis, the sign of a zero `y` decides between `π` and `-π`: `-0d0` is a real zero with a minus sign, and `atan2(-0d0, -1d0)` is `-π`.

From polar form back to a complex number, Euler's formula says that `exp(iθ)` is `cos(θ) + i sin(θ)`:

```fortran
z = r * exp(cmplx(0d0, theta, kind(1d0)))
z = cmplx(r * cos(theta), r * sin(theta), kind(1d0))   ! the same
```

Fortran has no named constant for π; `acos(-1d0)` and `4 * atan(1d0)` both compute it to full double precision.

Polar form explains complex multiplication: the distances multiply, and the angles add.
So multiplying by `exp(iθ)`, whose distance is `1`, rotates a point around the origin by `θ`, and multiplying by a real number `k` scales its distance by `k`.
This makes many problems in plane geometry, such as rotating shapes or moving along a radius, much shorter with complex numbers than with separate `x` and `y` coordinates.

Results of trigonometric functions are rarely exact: `exp(cmplx(0d0, acos(-1d0), kind(1d0)))` gives `(-1.0d0, 1.2246467991473532d-16)`, not exactly `-1`.

## Input and output

List-directed output, with `print *`, shows a complex number in parentheses, as `(3.0000000000000000,4.0000000000000000)`.
In a format, from the [String Formatting concept][concept-string-formatting], a complex value takes two edit descriptors, one for each part:

```fortran
write(text, '(f0.2, " + ", f0.2, "i")') (3d0, 4d0)   ! text => "3.00 + 4.00i"
```

## Further reading

- [GNU Fortran: CMPLX][ref-gfortran-cmplx]
- [GNU Fortran: AIMAG][ref-gfortran-aimag]
- [GNU Fortran: ATAN2][ref-gfortran-atan2]
- [Wikipedia: Complex number][wiki-complex-number]
- [Wikipedia: Euler's formula][wiki-eulers-formula]
- [Wikipedia: Polar coordinate system][wiki-polar]

[concept-kinds]: https://exercism.org/tracks/fortran/concepts/kinds
[concept-optional-arguments]: https://exercism.org/tracks/fortran/concepts/optional-arguments
[concept-string-formatting]: https://exercism.org/tracks/fortran/concepts/string-formatting
[ref-gfortran-aimag]: https://gcc.gnu.org/onlinedocs/gfortran/AIMAG.html
[ref-gfortran-atan2]: https://gcc.gnu.org/onlinedocs/gfortran/ATAN2.html
[ref-gfortran-cmplx]: https://gcc.gnu.org/onlinedocs/gfortran/CMPLX.html
[wiki-complex-number]: https://en.wikipedia.org/wiki/Complex_number
[wiki-eulers-formula]: https://en.wikipedia.org/wiki/Euler%27s_formula
[wiki-polar]: https://en.wikipedia.org/wiki/Polar_coordinate_system
