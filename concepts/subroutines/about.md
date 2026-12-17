# About

Fortran has two kinds of procedure.
A *function*, from the [Basics concept][concept-basics], computes one result, and is used in an expression.
A *subroutine* has no result.
Instead, it is run with a `call` statement, and passes its results back through its arguments.

## Writing and calling a subroutine

A subroutine is written like a function, with `subroutine` in place of `function` and no result type:

```fortran
subroutine split_time(total_minutes, hours, minutes)
  integer, intent(in) :: total_minutes
  integer, intent(out) :: hours
  integer, intent(out) :: minutes

  hours = total_minutes / 60
  minutes = mod(total_minutes, 60)
end subroutine split_time
```

The `call` statement runs it.
The caller passes its own variables for `hours` and `minutes`, and the subroutine sets them:

```fortran
integer :: h, m

call split_time(135, h, m)
! h => 2
! m => 15
```

A subroutine goes after `contains` in a module, alongside the functions, in any order.
A subroutine cannot be used in an expression: `h = split_time(135, h, m)` is a compile error, `Unexpected use of subroutine name`.

A subroutine with no arguments is declared as `subroutine reset()`, and can be called as `call reset()` or `call reset`.

## Intent

Every argument should say what the procedure does with it:

| Intent          | On entry                      | Inside the procedure          | On return                               |
| --------------- | ----------------------------- | ----------------------------- | --------------------------------------- |
| `intent(in)`    | has the caller's value        | can be read, not changed      | unchanged                               |
| `intent(out)`   | has no value: it is undefined | must be set before it is read | the caller's variable has the new value |
| `intent(inout)` | has the caller's value        | can be read and changed       | the caller's variable has the new value |

- Assigning to an `intent(in)` argument is a compile error: `Dummy argument 'x' with INTENT(IN) in variable definition context`.
- An `intent(out)` argument starts with no defined value, even if the caller's variable had one.
  Reading it before setting it is a bug, and GFortran warns about an `intent(out)` argument that is never set: `Dummy argument 'x' was declared INTENT(OUT) but was not set`.
- For an `intent(out)` or `intent(inout)` argument, the caller must pass a variable, an array element or an array section, since the subroutine will change it.
  A constant or an expression, as in `call bump(5)` or `call bump(n + 1)`, is a compile error: `Non-variable expression in variable definition context`.

The intents are a promise that the compiler checks, and they tell a reader what each argument is for.

## Changing an argument

In C, Java, JavaScript, Python and Go, assigning to a parameter inside a function never changes the caller's variable.
Changing the elements of an array or list (a slice, in Go) that was passed in is another matter: the caller sees that change in all of them.
In Fortran, a procedure's argument stands for the caller's own variable, so an assignment to an `intent(inout)` or `intent(out)` argument changes the caller's variable:

```fortran
subroutine add_bonus(score, bonus)
  integer, intent(inout) :: score
  integer, intent(in) :: bonus

  score = score + bonus
end subroutine add_bonus

integer :: points

points = 10
call add_bonus(points, 5)
! points => 15
```

This is close to `ref` arguments in C#, `inout` parameters in Swift, and reference parameters (`int&`) in C++.
Unlike C# and Swift, but like C++, Fortran needs no special mark at the call site.

### Changing an array in place

An array argument with `intent(inout)` lets a subroutine change the caller's array, element by element:

```fortran
subroutine double_all(values)
  integer, intent(inout) :: values(:)
  integer :: i

  do i = 1, size(values)
    values(i) = 2 * values(i)
  end do
end subroutine double_all

integer :: marks(3)

marks = [4, 7, 9]
call double_all(marks)
! marks => [8, 14, 18]
```

Passing a section, such as `call double_all(marks(2:3))`, changes only those elements, as sections from the [Arrays concept][concept-arrays] would suggest.

### Filling an array

An array argument with `intent(out)` lets a subroutine fill an array that the caller has declared.
With an assumed-shape argument such as `squares(:)`, the subroutine takes its size from the caller's array, so the caller decides how many elements to fill:

```fortran
subroutine fill_squares(squares)
  integer, intent(out) :: squares(:)
  integer :: i

  do i = 1, size(squares)
    squares(i) = i * i
  end do
end subroutine fill_squares

integer :: first_squares(4)

call fill_squares(first_squares)
! first_squares => [1, 4, 9, 16]
```

The caller's array must already have the right size.
When only the subroutine can know the size, it needs an allocatable argument, from the [Allocatable Arrays concept][concept-allocatable-arrays].

## Returning several results

A function returns one result.
A subroutine can pass back as many as it needs, each through an `intent(out)` argument, as `split_time` does above.
This is how Fortran does what Go and Python do by returning several values at once.

Results can be of different types:

```fortran
subroutine summarize(values, total, average)
  integer, intent(in) :: values(:)
  integer, intent(out) :: total
  double precision, intent(out) :: average
  integer :: i

  total = 0
  do i = 1, size(values)
    total = total + values(i)
  end do
  average = dble(total) / size(values)
end subroutine summarize

integer :: total
double precision :: average

call summarize([3, 4, 8], total, average)
! total => 15
! average => 5.0d0
```

## Leaving early

`return` leaves a subroutine at once, as it does a function.
It takes no value.
Before leaving, make sure that every `intent(out)` argument has been set.

## Arguments without an intent

`intent` is optional, and an argument without one can be read and changed.
Then nothing checks that the caller passes a variable, so a mistake shows up only when the program runs:

```fortran
subroutine double_it(x)
  integer :: x   ! no intent

  x = 2 * x
end subroutine double_it

call double_it(3)   ! compiles, but crashes with a segmentation fault
```

With `intent(inout)`, the same call is a compile error.
Always give every argument an intent.

## The same variable twice

The standard forbids passing the same variable for two arguments when the procedure changes either of them, as in `call swap(n, n)`.
GFortran compiles such a call without an error or a warning, and the result is unpredictable, so avoid it.

## Functions or subroutines?

Use a function when a procedure computes a single value from its arguments, and changes nothing else:

- it can be used directly in an expression, such as `if (is_valid(code)) then`;
- every argument is `intent(in)`.

Use a subroutine when a procedure:

- has several results;
- changes its arguments in place, as `double_all` does;
- does something rather than computing a value, such as printing.

Fortran allows a function to have `intent(out)` and `intent(inout)` arguments, but avoid them.
A compiler need not evaluate every function call in an expression: in `.false. .and. is_valid(code)`, it may skip `is_valid`, since the result is `.false.` anyway, as the [Booleans concept][concept-booleans] explains.
Any change that the function makes to its arguments may then never happen.
A pure function, from the [Elemental Procedures concept][concept-elemental-procedures], may not change its arguments at all.

Subroutines can be `pure` and `elemental` too.

A procedure can even be an argument of another procedure, as the [Procedure Arguments concept][concept-procedure-arguments] shows.

## Keyword arguments

Arguments can also be passed by name, in any order, such as `call split_time(135, minutes=m, hours=h)`.
The [Optional Arguments concept][concept-optional-arguments] explains keyword arguments, and arguments that the caller may leave out.

## Further reading

- [Fortran-lang: Subroutines][ref-fortran-subroutines]
- [Intel Fortran: `SUBROUTINE`][web-intel-subroutine]
- [Intel Fortran: `INTENT`][web-intel-intent]
- [Wikibooks: Subroutines][web-wikibooks-subroutines]

[concept-allocatable-arrays]: https://exercism.org/tracks/fortran/concepts/allocatable-arrays
[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-booleans]: https://exercism.org/tracks/fortran/concepts/booleans
[concept-elemental-procedures]: https://exercism.org/tracks/fortran/concepts/elemental-procedures
[concept-optional-arguments]: https://exercism.org/tracks/fortran/concepts/optional-arguments
[concept-procedure-arguments]: https://exercism.org/tracks/fortran/concepts/procedure-arguments
[ref-fortran-subroutines]: https://fortran-lang.org/learn/quickstart/organising_code/#subroutines
[web-intel-intent]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/intent.html
[web-intel-subroutine]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/subroutine.html
[web-wikibooks-subroutines]: https://en.wikibooks.org/wiki/Fortran/Fortran_procedures_and_functions#Subroutine
