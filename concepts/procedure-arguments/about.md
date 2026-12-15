# About

A procedure can take another procedure as an argument, and call it.
This lets one procedure do a job in many ways: apply any function to every element of an array, count the elements that pass any test, or find the area under any curve.

Languages such as Python, JavaScript and Julia treat functions as values, which can be stored in variables, returned from other functions, and written on the spot as anonymous functions, or lambdas.
Fortran is more limited:

- a procedure can be passed as an argument, which is what this concept covers;
- there are no anonymous functions or lambdas, so every procedure that is passed must be written, and named, in the usual way;
- a procedure cannot return another procedure, and the closest thing to a variable that holds a procedure is a *procedure pointer*, which this syllabus does not cover.

This makes Fortran's procedure arguments closer to function pointers in C than to Python's functions.

## Passing a procedure

Here is a function that applies another function, `f`, to every element of an array, much as `map` does in Python and JavaScript:

```fortran
function apply_to_all(f, values) result(results)
  interface
    integer function f(x)
      integer, intent(in) :: x
    end function f
  end interface
  integer, intent(in) :: values(:)
  integer :: results(size(values))
  integer :: i

  do i = 1, size(values)
    results(i) = f(values(i))
  end do
end function apply_to_all
```

The argument `f` is declared with an `interface` block.
The block repeats the first line and the declarations of a function, without its body: it says what kind of function `f` must be, here one that takes an `integer` and returns an `integer`.
Inside `apply_to_all`, `f` is called like any other function.

The caller passes the name of a function, without parentheses or arguments:

```fortran
integer function square(x)
  integer, intent(in) :: x

  square = x * x
end function square

! apply_to_all(square, [1, 2, 3])   ! => [1, 4, 9]
```

The compiler checks that the function passed matches the interface: its arguments, their types and intents, and the type of its result.
A mismatch is a compile error, such as `Interface mismatch in dummy procedure 'f' at (1): Type mismatch in function result (INTEGER(4)/REAL(8))`.

A function of your own with the `elemental` prefix, from the [Elemental Procedures concept][concept-elemental-procedures], cannot be passed.

Subroutines can be passed in the same way, with a `subroutine` in the interface block.

## Abstract interfaces

Writing out the interface block for every procedure argument soon gets repetitive.
An *abstract interface*, declared once in the module before `contains`, gives the interface a name:

```fortran
module mapping
  implicit none

  abstract interface
    integer function int_function(x)
      integer, intent(in) :: x
    end function int_function

    logical function int_test(x)
      integer, intent(in) :: x
    end function int_test
  end interface

contains

  ...

end module mapping
```

The names, `int_function` and `int_test`, are names of interfaces, not of real functions.
A `procedure` declaration then declares an argument with that interface:

```fortran
integer function count_if(test, values)
  procedure(int_test) :: test
  integer, intent(in) :: values(:)
  integer :: i

  count_if = 0
  do i = 1, size(values)
    if (test(values(i))) count_if = count_if + 1
  end do
end function count_if

logical function is_even(x)
  integer, intent(in) :: x

  is_even = mod(x, 2) == 0
end function is_even

! count_if(is_even, [1, 2, 3, 4, 6])   ! => 3
```

`procedure(int_test) :: test` means the same as an interface block for `test`, but it is shorter, and every procedure that takes a test can share it.

An interface block does not see the names declared around it, such as a derived type or a kind of the module.
An `import` statement brings them in:

```fortran
type :: point
  integer :: x, y
end type point

abstract interface
  logical function point_test(p)
    import :: point
    type(point), intent(in) :: p
  end function point_test
end interface
```

## An example: numerical integration

Procedure arguments are an old and common pattern in scientific code, which often needs a calculation that works for any function.
The trapezoid rule finds the area under a curve approximately, by adding up the areas of thin trapezoids:

```fortran
abstract interface
  double precision function real_function(x)
    double precision, intent(in) :: x
  end function real_function
end interface

...

double precision function trapezoid(f, a, b, n)
  procedure(real_function) :: f
  double precision, intent(in) :: a, b
  integer, intent(in) :: n
  double precision :: h
  integer :: i

  h = (b - a) / n
  trapezoid = (f(a) + f(b)) / 2
  do i = 1, n - 1
    trapezoid = trapezoid + f(a + i * h)
  end do
  trapezoid = trapezoid * h
end function trapezoid

double precision function cube(x)
  double precision, intent(in) :: x

  cube = x**3
end function cube

! trapezoid(cube, 0.0d0, 1.0d0, 100)   ! => 0.250025..., close to the exact 0.25
```

## Optional procedure arguments

A procedure argument can be `optional`, as in the [Optional Arguments concept][concept-optional-arguments], and `present` tells whether it was given:

```fortran
integer function transform(x, f)
  integer, intent(in) :: x
  procedure(int_function), optional :: f

  if (present(f)) then
    transform = f(x)
  else
    transform = x
  end if
end function transform

! transform(5)           ! => 5
! transform(5, square)   ! => 25
```

## Pure procedure arguments

A pure procedure, from the [Elemental Procedures concept][concept-elemental-procedures], may call only pure procedures, and that includes its procedure arguments.
So the interface must say `pure`:

```fortran
abstract interface
  pure integer function pure_int_function(x)
    integer, intent(in) :: x
  end function pure_int_function
end interface
```

A pure procedure with an argument declared as `procedure(int_function)` is a compile error, `Dummy procedure 'f' of PURE procedure at (1) must also be PURE`.
And passing a function that is not pure, where the interface says `pure`, is an interface mismatch.

## What can be passed

- Any procedure in a module, whether a function or a subroutine, as long as it matches the interface.
- An elemental procedure that you write cannot be passed: it is a compile error, `ELEMENTAL non-INTRINSIC procedure 'twice' is not allowed as an actual argument`.
  Write a function that is not elemental, or a pure one, to pass instead.
- Only some built-in functions can be passed, and only after an `intrinsic` declaration, such as `intrinsic :: dsqrt` in the calling procedure.
  The name passed must be a *specific* name, for one type: `sqrt` passes the square root of a default `real`, so for `double precision` it is `dsqrt`, and for an `integer` absolute value it is `iabs`.
  Many built-in functions, such as `max` and `min`, cannot be passed at all: `Intrinsic 'max' at (1) is not allowed as an actual argument`.
  It is usually simpler to wrap the built-in function in a function of your own, and pass that.

### Internal procedures

A procedure can contain procedures of its own, between a `contains` statement and the procedure's own `end` statement.
These *internal procedures* can use the variables of the procedure that contains them, and since Fortran 2008 they can be passed as arguments:

```fortran
integer function scaled_sum(values, factor)
  integer, intent(in) :: values(:)
  integer, intent(in) :: factor

  scaled_sum = sum(apply_to_all(times_factor, values))

contains

  integer function times_factor(x)
    integer, intent(in) :: x

    times_factor = x * factor
  end function times_factor
end function scaled_sum

! scaled_sum([1, 2, 3], 10)   ! => 60
```

`times_factor` uses `factor`, an argument of `scaled_sum`, which is as close as Fortran comes to a closure.
But GFortran builds such calls with small pieces of code on the stack, and the linker warns that the program `requires executable stack`.
Some systems refuse to run such programs, so use internal procedures as arguments with care.

## Further reading

- [Fortran-lang: Procedures][ref-fortran-organising-code]
- [Intel Fortran: Abstract interfaces][web-intel-abstract-interface]
- [Intel Fortran: `PROCEDURE` declaration][web-intel-procedure]
- [Wikipedia: Higher-order function][wiki-higher-order-function]
- [Wikipedia: Trapezoidal rule][wiki-trapezoidal-rule]

[concept-elemental-procedures]: https://exercism.org/tracks/fortran/concepts/elemental-procedures
[concept-optional-arguments]: https://exercism.org/tracks/fortran/concepts/optional-arguments
[ref-fortran-organising-code]: https://fortran-lang.org/learn/quickstart/organising_code/
[web-intel-abstract-interface]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/abstract-interface.html
[web-intel-procedure]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/procedure.html
[wiki-higher-order-function]: https://en.wikipedia.org/wiki/Higher-order_function
[wiki-trapezoidal-rule]: https://en.wikipedia.org/wiki/Trapezoidal_rule
