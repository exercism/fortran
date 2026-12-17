# About

A procedure can let the caller leave some of its arguments out.
Such arguments are *optional*, and the procedure checks whether each one was given.
Any argument can also be passed by its name, as a *keyword argument*, which makes calls clearer and lets the caller skip optional arguments.

## Optional arguments

The `optional` attribute marks an argument that the caller may leave out.
The built-in function `present` tells the procedure whether it was given:

```fortran
integer function cooking_time(layers, minutes_per_layer)
  integer, intent(in) :: layers
  integer, intent(in), optional :: minutes_per_layer

  if (present(minutes_per_layer)) then
    cooking_time = layers * minutes_per_layer
  else
    cooking_time = layers * 2
  end if
end function cooking_time

! cooking_time(3, 4)   ! => 12
! cooking_time(3)      ! => 6
```

- `present` takes the name of an optional argument, and returns `.true.` if the caller gave it.
  For an argument that is not optional, `present` is a compile error.
- Optional arguments usually come after the required ones, so that a call can simply stop before them.

### Never use an absent argument

An argument that the caller left out does not exist.
Reading or setting it is a bug, which the compiler does not catch.
With GFortran, the program usually crashes with a segmentation fault:

```fortran
integer function careless_time(layers, minutes_per_layer)
  integer, intent(in) :: layers
  integer, intent(in), optional :: minutes_per_layer

  careless_time = layers * minutes_per_layer   ! wrong if minutes_per_layer is absent
end function careless_time

! careless_time(3)   ! crashes
```

So check `present` before every use.

An absent argument can still be passed on to an optional argument of another procedure, which then sees it as absent too:

```fortran
integer function double_cooking_time(layers, minutes_per_layer)
  integer, intent(in) :: layers
  integer, intent(in), optional :: minutes_per_layer

  double_cooking_time = 2 * cooking_time(layers, minutes_per_layer)
end function double_cooking_time

! double_cooking_time(3)   ! => 12
```

## Default values

Unlike Python, C++, Kotlin or Julia, Fortran has no syntax for a default value in the argument list.
The usual way to get one is a local variable, set from the argument if it is present, and to the default otherwise:

```fortran
integer function cooking_time(layers, minutes_per_layer)
  integer, intent(in) :: layers
  integer, intent(in), optional :: minutes_per_layer
  integer :: minutes

  if (present(minutes_per_layer)) then
    minutes = minutes_per_layer
  else
    minutes = 2
  end if

  cooking_time = layers * minutes
end function cooking_time
```

The rest of the procedure then uses `minutes`, and never needs to check `present` again.

There are two tempting shortcuts, and both are wrong.

1. `minutes = merge(minutes_per_layer, 2, present(minutes_per_layer))` looks like a neat way to choose.
   But `merge`, from the [Booleans concept][concept-booleans], is a function, so all its arguments may be evaluated.
   It may therefore read `minutes_per_layer` when it is absent, and with GFortran it crashes.
2. `integer :: minutes = 2` gives `minutes` an initial value in its declaration.
   But a local variable with an initial value keeps its value from one call to the next, and the initial value is set only once, when the program starts.
   After `cooking_time(3, 4)`, a later `cooking_time(3)` uses `4`, not `2`, and gives `12`.
   GFortran gives no warning.

Set the default with an assignment, as above.

## Optional `intent(out)` arguments

A subroutine, from the [Subroutines concept][concept-subroutines], can have optional `intent(out)` arguments, for results that the caller may not want:

```fortran
subroutine convert(celsius, fahrenheit, kelvin)
  double precision, intent(in) :: celsius
  double precision, intent(out) :: fahrenheit
  double precision, intent(out), optional :: kelvin

  fahrenheit = celsius * 1.8d0 + 32
  if (present(kelvin)) kelvin = celsius + 273.15d0
end subroutine convert
```

```fortran
double precision :: f, k

call convert(100.0d0, f)      ! f => 212.0d0
call convert(100.0d0, f, k)   ! f => 212.0d0, k => 373.15d0
```

Setting `kelvin` when it is absent is the same bug as reading it, so check `present` first.

## Keyword arguments

In a call, any argument can be given by the name it has inside the procedure, as `name=value`:

```fortran
cooking_time(layers=3, minutes_per_layer=4)   ! => 12
cooking_time(minutes_per_layer=4, layers=3)   ! => 12
```

Keyword arguments can come in any order, and they say what each value means.
Some built-in functions are usually called this way, such as `maxloc(a, dim=1)` from the [Array Operations concept][concept-array-operations], and `index(s, "an", back=.true.)`.

Positional and keyword arguments can be mixed, but the positional ones come first.
Once one argument has a keyword, all the rest must have one too:

```fortran
cooking_time(3, minutes_per_layer=4)   ! => 12
cooking_time(layers=3, 4)              ! compile error: Missing keyword name in actual argument list
```

When a procedure has several optional arguments, keywords let a caller leave out an earlier one and give a later one:

```fortran
integer function box_volume(length, width, height)
  integer, intent(in) :: length
  integer, intent(in), optional :: width
  integer, intent(in), optional :: height
  integer :: w, h

  w = length
  h = length
  if (present(width)) w = width
  if (present(height)) h = height

  box_volume = length * w * h
end function box_volume

! box_volume(2)             ! => 8, a cube
! box_volume(2, 3)          ! => 12, with height 2
! box_volume(2, height=5)   ! => 20, with width 2
```

This function also shows a shorter way to set a default: assign it first, then replace it if the argument is present.

Keywords also let a caller give the arguments in any order, as in `call divide(17, 5, remainder=r, quotient=q)`.

GFortran also reports a keyword that the procedure does not have, `Keyword argument 'c' at (1) is not in the procedure`, and an argument given twice, once by position and once by keyword.

The names of the arguments become part of how a procedure is called.
Renaming an argument breaks every call that uses its old name as a keyword.

### Keywords need an interface

Keyword arguments and optional arguments work only when the compiler knows the procedure's arguments where it is called: in Fortran's terms, the procedure has an *explicit interface*.
Every procedure in a module has one, in the module itself and wherever the module is used, so on this track this always holds.

## Optional arguments and Python

Python's default values look similar, but differ in two ways:

- A Python function sees a value for every parameter, either the caller's or the default; a Fortran procedure sees an argument that may not exist, and must check with `present`.
- Python evaluates a default once, when the function is defined, which is a well-known trap for a mutable default such as a list.
  Fortran has no default in the argument list, but a local variable with an initial value is a similar trap, described above.

## Further reading

- [Fortran-lang: Optional arguments][ref-fortran-optional]
- [Wikibooks: Optional arguments][web-wikibooks-optional]
- [Wikibooks: Keyword arguments][web-wikibooks-keyword]
- [Intel Fortran: `OPTIONAL`][web-intel-optional]
- [Intel Fortran: `PRESENT`][web-intel-present]

[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[concept-booleans]: https://exercism.org/tracks/fortran/concepts/booleans
[concept-subroutines]: https://exercism.org/tracks/fortran/concepts/subroutines
[ref-fortran-optional]: https://fortran-lang.org/learn/quickstart/organising_code/#optional-arguments
[web-intel-optional]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/optional.html
[web-intel-present]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/present.html
[web-wikibooks-keyword]: https://en.wikibooks.org/wiki/Fortran/Fortran_procedures_and_functions#Keyword_arguments
[web-wikibooks-optional]: https://en.wikibooks.org/wiki/Fortran/Fortran_procedures_and_functions#Optional_arguments
