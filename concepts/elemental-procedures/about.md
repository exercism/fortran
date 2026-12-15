# About

Many built-in functions, such as `abs`, `sqrt` and `mod`, work on a single value or on a whole array, as the [Array Operations concept][concept-array-operations] shows.
Such functions are *elemental*.
Fortran lets you write elemental functions of your own, and also *pure* functions, which promise to have no side effects.

## Pure functions

A [pure function][wiki-pure-function] computes its result from its arguments alone, and changes nothing else.
The `pure` prefix makes this promise, and the compiler checks it:

```fortran
pure integer function triangle(n)
  integer, intent(in) :: n

  triangle = n * (n + 1) / 2
end function triangle
```

A pure function may not:

- change its arguments: every argument must be `intent(in)`;
- change a variable of its module, or of the program;
- read or write anything, so no `print`, and no `read` or `write` with a file or the screen, although writing into a string, from the [String Formatting concept][concept-string-formatting], is allowed;
- stop the program: `stop` and `error stop` are not allowed in Fortran 2008, although Fortran 2018 allows `error stop`;
- call any procedure that is not itself pure;
- give a local variable an initial value in its declaration, since that would keep its value from one call to the next.

Each of these is a compile error, such as `PRINT statement at (1) not allowed within PURE procedure`.

A pure function can still take and return arrays, use loops and local variables, and call other pure functions, including almost every built-in function.

### Why use `pure`?

- The compiler checks the promise, which catches mistakes such as changing a variable by accident.
- A reader knows at once that calling the function changes nothing else.
- The compiler is free to reorder or run calls in parallel, which can make code faster.
- Some places, such as inside another pure function, accept only pure functions.

It is good practice to make every function pure that can be.

## Elemental functions

An elemental function is written for scalar arguments, and returns a scalar, but it can be called on arrays as well.
It is declared with the `elemental` prefix:

```fortran
elemental double precision function fahrenheit(celsius)
  double precision, intent(in) :: celsius

  fahrenheit = celsius * 9 / 5 + 32
end function fahrenheit
```

Called on a scalar, it gives a scalar; called on an array, it is applied to each element, and gives an array of the same shape:

```fortran
fahrenheit(100d0)                  ! => 212d0
fahrenheit([0d0, 20d0, 100d0])     ! => [32d0, 68d0, 212d0]
```

Every argument of an elemental function must be a scalar: declaring one as an array is a compile error.

An elemental function is also pure, so it has all the restrictions of a pure function.
Fortran 2008 added `impure elemental`, for an elemental function that needs to break them, for example to print something; it is rarely needed.

### Several arguments

When an elemental function has several arguments, any of them can be arrays, and they are taken element by element.
Arrays must have the same shape, and a scalar is used with every element, just as with the operators of the [Array Operations concept][concept-array-operations]:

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

The compiler reports arrays of different sizes when it can see them.
When it cannot, for example inside a function whose array arguments are assumed-shape, nothing stops the program, and the result is wrong: no error is reported.

Elemental functions work on matrices too, from the [Multi-dimensional Arrays concept][concept-multi-dimensional-arrays], or on arrays of any rank.

### Elemental functions calling each other

Since an elemental function is pure, it may call other pure and elemental functions.
Inside it, every value is a scalar, so it calls them on scalars:

```fortran
elemental integer function double_and_clamp(n)
  integer, intent(in) :: n

  double_and_clamp = clamp(2 * n, 0, 10)
end function double_and_clamp
```

```fortran
double_and_clamp([1, 4, 8, -1])   ! => [2, 8, 10, 0]
```

### Elemental or not?

A function can be elemental when each element of the result depends only on the matching elements of the arguments.
A function that combines several elements, such as a sum, an average or a distance between two points, cannot be elemental: it takes arrays, and can be pure instead:

```fortran
pure double precision function mean(values)
  double precision, intent(in) :: values(:)

  mean = sum(values) / size(values)
end function mean
```

Writing a function once, for a scalar, and getting the array version free is the main reason to use `elemental`.
It replaces a loop over the elements in the caller, and one version of the function for each rank of array.

## Elemental subroutines

Subroutines, from the [Subroutines concept][concept-subroutines], can be `pure` and `elemental` too, with the same rules.
An elemental subroutine can change its `intent(inout)` or `intent(out)` arguments, element by element.

## Passing functions as arguments

An elemental function applies itself to every element of an array.
To write a procedure that applies any function to an array, as `map` does in other languages, pass the function as an argument, as in the [Procedure Arguments concept][concept-procedure-arguments].
The function passed may be `pure`, but not `elemental`.

## Recursion

In Fortran 2008, an elemental function cannot also be `recursive`; GFortran reports `Fortran 2018: ELEMENTAL attribute conflicts with RECURSIVE attribute`.
A `pure` function can be recursive, as in the [Recursion concept][concept-recursion].

## Further reading

- The Fortran-lang site has a page on [element-wise operations on arrays][ref-fortran-element-operations], which compares elemental functions with other ways to apply a function to every element.
- Wikibooks covers [pure procedures][web-wikibooks-pure] and [elemental procedures][web-wikibooks-elemental].
- The Intel Fortran reference describes [`pure`][web-intel-pure], [`elemental`][web-intel-elemental] and [`impure`][web-intel-impure].

[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[concept-multi-dimensional-arrays]: https://exercism.org/tracks/fortran/concepts/multi-dimensional-arrays
[concept-procedure-arguments]: https://exercism.org/tracks/fortran/concepts/procedure-arguments
[concept-recursion]: https://exercism.org/tracks/fortran/concepts/recursion
[concept-string-formatting]: https://exercism.org/tracks/fortran/concepts/string-formatting
[concept-subroutines]: https://exercism.org/tracks/fortran/concepts/subroutines
[ref-fortran-element-operations]: https://fortran-lang.org/learn/best_practices/element_operations/
[web-intel-elemental]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/elemental.html
[web-intel-impure]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/impure.html
[web-intel-pure]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/pure.html
[web-wikibooks-elemental]: https://en.wikibooks.org/wiki/Fortran/Fortran_procedures_and_functions#Elemental
[web-wikibooks-pure]: https://en.wikibooks.org/wiki/Fortran/Fortran_procedures_and_functions#Pure_procedures
[wiki-pure-function]: https://en.wikipedia.org/wiki/Pure_function
