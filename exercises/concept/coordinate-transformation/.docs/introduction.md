# Introduction

## Elemental Procedures

Many built-in functions, such as `abs` and `sqrt`, work on a single value or on a whole array.
Such functions are *elemental*, and you can write your own.

### Pure functions

A *pure* function computes its result from its arguments alone, and changes nothing else.
The `pure` prefix makes this promise, and the compiler checks it.
The prefix goes first, before the type of the result:

```fortran
pure integer function triangle(n)
  integer, intent(in) :: n

  triangle = n * (n + 1) / 2
end function triangle

! triangle(4)   ! => 10
```

Among other things, a pure function may not change its arguments, so every argument must be `intent(in)`.
It may not change a variable outside the function, or `print` anything, and it may call only other pure functions.
Breaking any of these rules is a compile error.

### Elemental functions

An *elemental* function is written for scalar arguments and a scalar result, with the `elemental` prefix:

```fortran
elemental double precision function fahrenheit(celsius)
  double precision, intent(in) :: celsius

  fahrenheit = celsius * 9 / 5 + 32
end function fahrenheit
```

It can be called on a scalar, or on an array, when it is applied to each element and gives an array of the same size:

```fortran
fahrenheit(100d0)                  ! => 212d0
fahrenheit([0d0, 20d0, 100d0])     ! => [32d0, 68d0, 212d0]
```

Every argument of an elemental function must be *declared* as a scalar, even though the caller can pass an array.
An elemental function is also pure, so it follows the same rules.

### Several arguments

When an elemental function has several arguments, it takes them element by element.
Array arguments must have the same size, and a scalar argument is used with every element, as with the operators in the [Array Operations concept][concept-array-operations]:

```fortran
elemental integer function clamp(n, low, high)
  integer, intent(in) :: n, low, high

  clamp = min(max(n, low), high)
end function clamp
```

Called on scalars and arrays:

```fortran
clamp(12, 0, 10)                      ! => 10
clamp([-5, 3, 12], 0, 10)             ! => [0, 3, 10]
clamp([-5, 3, 12], [0, 5, 0], 10)     ! => [0, 5, 10]
```

An elemental function may call other elemental functions.
Inside it, every value is a scalar:

```fortran
elemental integer function double_and_clamp(n)
  integer, intent(in) :: n

  double_and_clamp = clamp(2 * n, 0, 10)
end function double_and_clamp
```

```fortran
double_and_clamp([1, 4, 8, -1])   ! => [2, 8, 10, 0]
```

### Pure functions on arrays

A function that combines several elements, such as a sum or an average, cannot be elemental, since it needs the whole array.
It can still be pure:

```fortran
pure double precision function mean(values)
  double precision, intent(in) :: values(:)

  mean = sum(values) / size(values)
end function mean
```

```fortran
mean([1d0, 2d0, 6d0])   ! => 3d0
```

[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
