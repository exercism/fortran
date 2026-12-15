# Introduction

## Basics

Fortran was the first widely used high-level programming language.
It first appeared in 1957, and is still developed and widely used, especially for scientific computing.

This track uses a modern form of the language, the Fortran 2008 standard.
Your code is compiled and tested with the GNU Fortran compiler, GFortran.

### Modules

On this track, each solution is a *module*, a named container for constants and functions.
The tests are in a separate program, which uses your module.

```fortran
module geometry
  implicit none

  ! Constants go here

contains

  ! Functions go here

end module geometry
```

- `implicit none` tells the compiler to report an error if you forget to declare a name.
  Always include it.
- `contains` separates the declarations from the functions.
- `!` starts a comment, which runs to the end of the line.
  In this syllabus, `! =>` in a code example shows the value of an expression.

The exercise files already contain this outline for you.

### Declarations

Fortran is statically typed: each variable has a fixed type, which you *declare* before using the variable.
This concept uses only one type, `integer`, for whole numbers.

```fortran
integer :: width
```

The `parameter` attribute declares a constant.
It must be given a value, which can never change:

```fortran
integer, parameter :: sides = 4
```

### Arithmetic

`+`, `-` and `*` add, subtract and multiply, and parentheses group as you would expect.

```fortran
2 + 3 * 4    ! => 14
(2 + 3) * 4  ! => 20
```

### Functions

Here is a module with a constant and two functions.
The first finds the distance around a square, and the second finds the distance around a frame, placed outside the square with a gap on each side:

```fortran
module geometry
  implicit none

  integer, parameter :: sides = 4

contains

  integer function perimeter(length)
    integer, intent(in) :: length

    perimeter = sides * length
  end function perimeter

  integer function frame_length(length, gap)
    integer, intent(in) :: length
    integer, intent(in) :: gap
    integer :: outer_length

    outer_length = length + 2 * gap
    frame_length = perimeter(outer_length)
  end function frame_length

end module geometry
```

Calling the functions gives these results:

```fortran
perimeter(3)        ! => 12
frame_length(3, 1)  ! => 20
```

- The first line gives the type of the result, then the function's name and its arguments.
- All declarations come first, before any other statements.
- Each argument must be declared too.
  `intent(in)` says that the function only reads it.
  The compiler calls an argument inside the function a *dummy argument*: the warning `Unused dummy argument` means that the function does not use it yet.
- A function can declare variables of its own, such as `outer_length`, for values it needs along the way.
- To set the result, assign a value to the function's own name.
  You cannot write `return` with a value, as you would in Python, Java or JavaScript.
- Functions can use the module's constants, and can call each other in any order.

By convention, names are lowercase words separated by underscores, such as `frame_length`.

### Long lines

A line can have up to 132 characters, and a longer one is a compile error.
To continue a statement on the next line, end the line with `&`:

```fortran
outer_length = length &
               + 2 * gap
```
