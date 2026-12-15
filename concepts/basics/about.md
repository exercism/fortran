# About

[Fortran][wiki-fortran] was the first widely used high-level programming language.
It was developed at IBM by a team led by [John Backus][wiki-backus], and first released in 1957.
The name comes from "Formula Translation".

The language has changed a lot since then, and it is still widely used for scientific computing, where speed matters.
Old programs, written in capital letters and laid out for punched cards, look quite different from modern Fortran.

This track uses the [Fortran 2008][web-f2008] standard, and your code is tested with [GFortran][ref-gfortran-manual], the GNU Fortran compiler.
The compiler is told to keep to that standard, so it rejects the GNU extensions to the language, and some features of newer standards.

In this syllabus, `! =>` in a code example shows the value of an expression.

## Programs and modules

A Fortran application has one main [`program`][ref-fortran-modules], where execution starts, and usually some modules.
A *module* is a named container for constants, functions and more.
A program gets access to a module's contents with `use`:

```fortran
module geometry
  implicit none

  integer, parameter :: sides = 4

contains

  integer function perimeter(length)
    integer, intent(in) :: length

    perimeter = sides * length
  end function perimeter

end module geometry

program main
  use geometry
  implicit none

  print *, perimeter(3)  ! prints 12
end program main
```

On this track, your solution is a module, and the tests are the program that uses it.

Inside a module, everything before `contains` is a declaration, and everything after it is a function, or a subroutine (see the [Subroutines concept][concept-subroutines]).
Functions can call each other in any order: they do not have to be defined before they are used.

### Printing

`print *,` followed by a list of values shows them on the screen.
It is useful for debugging locally, because your output appears when you run the tests on your own computer.
The website does not show this output.

Do not call a function that prints from inside another `print` statement, as in `print *, perimeter(3)` if `perimeter` itself prints: with GFortran, the program can hang.
Assign the function's result to a variable first, then print the variable.

This track's exercises ***never*** ask you to print anything.
Tests generally require you to return a value from a function, as described below.

## `implicit none`

Early Fortran did not require declarations.
The type of an undeclared variable depended on its first letter: names starting with `i` to `n` were integers, and the rest were real numbers (numbers with a decimal point).

This rule still applies unless you turn it off, so a misspelled name quietly becomes a new variable.
`implicit none` turns it off, and the compiler then reports an error instead:

```text
Error: Symbol 'lenght' at (1) has no IMPLICIT type; did you mean 'length'?
```

Put it at the top of every module and program, after any `use` lines.
In a module, it also covers the functions after `contains`.

## Declarations

Fortran is statically typed: each variable has a fixed type, which must be declared.
All the declarations in a function come first, before any statements that do something, such as an assignment.

```fortran
integer :: width
integer :: height, depth
```

A newly declared variable does not start at zero: its value is unpredictable until you assign one.

```fortran
width = 10
```

Here `=` is a statement, not an expression, so it has no value of its own.

### Constants

The `parameter` attribute declares a constant, whose value is worked out when the program is compiled:

```fortran
integer, parameter :: sides = 4
integer, parameter :: corners = 2 * sides  ! => 8
```

Trying to change a constant is a compile error.

### Pitfall: giving a variable a value in its declaration

It is tempting to give an ordinary variable a starting value in the same way:

```fortran
integer function next_count()
  integer :: total = 0

  total = total + 1
  next_count = total
end function next_count

! next_count()  ! => 1
! next_count()  ! => 2
```

In C, Java and JavaScript, `total` would start at zero in each call.
In Fortran, the value is set only once, before the program starts, and the variable then keeps its value *between* calls, so each call gives a different answer.
In a function, declare the variable on one line, and assign its starting value in a separate statement after the declarations.

This does not affect constants, which never change.

## Arithmetic

| Operator | Meaning        | Example  | Result |
| -------- | -------------- | -------- | ------ |
| `+`      | addition       | `2 + 3`  | 5      |
| `-`      | subtraction    | `2 - 3`  | -1     |
| `*`      | multiplication | `2 * 3`  | 6      |
| `/`      | division       | `8 / 3`  | 2      |
| `**`     | power          | `2 ** 3` | 8      |

Multiplication and division come before addition and subtraction, and parentheses change the order:

```fortran
2 + 3 * 4    ! => 14
(2 + 3) * 4  ! => 20
```

Dividing two integers drops any fractional part, as the table shows.
The [Numbers concept][concept-numbers] covers division in detail, along with numbers that have a decimal point.

The largest default integer is usually 2147483647.
Going beyond it while the program runs is not detected, and gives a wrong answer; the [Kinds concept][concept-kinds] shows how to work with larger numbers.

## Functions

A [function][ref-fortran-functions] takes some arguments and returns a result.

```fortran
integer function frame_length(length, gap)
  integer, intent(in) :: length
  integer, intent(in) :: gap
  integer :: outer_length

  outer_length = length + 2 * gap
  frame_length = 4 * outer_length
end function frame_length

! frame_length(3, 1)  ! => 20
```

- The line that starts the function gives the type of its result, its name and its arguments.
- The type of each argument is declared inside the function.
- `outer_length` is a *local variable*, which exists only inside the function.
- The result is whatever was last assigned to the function's name.

Fortran does have a `return` statement, but it only leaves the function early, and cannot be given a value as it can in Python, C, Java or JavaScript.
It is not needed at the end of a function.

### `intent(in)`

`intent(in)` says that a function only reads an argument.
It is optional, but recommended, since a Fortran function can otherwise change the caller's variables.
With `intent(in)`, trying to assign to the argument is a compile error.

The [Subroutines concept][concept-subroutines] covers the other intents.

### The `result` clause

There is another way to write a function, which gives the result a name of its own:

```fortran
function perimeter(length) result(total)
  integer, intent(in) :: length
  integer :: total

  total = 4 * length
end function perimeter

! perimeter(3)  ! => 12
```

The type of the result is now declared like that of any other variable.
The two forms are equivalent, so choose whichever is more readable.

## Names

Names start with a letter, followed by any combination of letters, digits and underscores, up to 63 characters.

Fortran ignores case, so `Width`, `WIDTH` and `width` are the same name.
By [convention][ref-fortran-style], modern code is in lowercase, with words separated by underscores, such as `frame_length`.

## Layout

- Each statement goes on its own line, without a semicolon at the end.
- Indentation is ignored by the compiler, but two or four spaces are usual; this track uses two.
- Everything after a `!` is a comment.
  There is no block comment.
- A line can have up to 132 characters.
  To continue a statement on the next line, end the line with `&`:

```fortran
total = first_distance + second_distance &
        + third_distance
```

## Compiler messages

The compiler reports both errors and warnings.
An *error* stops the build, so no tests run until you have fixed it.
Fix the first error first, since it may be the cause of the others.

A *warning* does not stop the build, but often points to a mistake.
For example, `Unused dummy argument` means that a function does not use one of its arguments ("dummy argument" is Fortran's name for an argument inside the function).
This is normal until you have completed that function.

[concept-kinds]: https://exercism.org/tracks/fortran/concepts/kinds
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[concept-subroutines]: https://exercism.org/tracks/fortran/concepts/subroutines
[ref-fortran-functions]: https://fortran-lang.org/learn/quickstart/organising_code/#functions
[ref-fortran-modules]: https://fortran-lang.org/learn/best_practices/modules_programs/
[ref-fortran-style]: https://fortran-lang.org/learn/best_practices/style_guide/
[ref-gfortran-manual]: https://gcc.gnu.org/onlinedocs/gfortran/
[web-f2008]: https://wg5-fortran.org/f2008.html
[wiki-backus]: https://en.wikipedia.org/wiki/John_Backus
[wiki-fortran]: https://en.wikipedia.org/wiki/Fortran
