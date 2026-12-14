# Introduction

A procedure can take another procedure as an argument, and call it.
This lets one procedure do a job in many ways, such as applying any function to every element of an array.

Unlike Python and JavaScript, Fortran has no anonymous functions, or lambdas: every procedure that is passed must be written, and named, in the usual way.

## Abstract interfaces

The compiler needs to know what kind of procedure an argument must be: what arguments it takes, and what it returns.
An *abstract interface*, declared in the module before `contains`, describes it and gives it a name:

```fortran
module mapping
  implicit none

  abstract interface
    integer function int_function(x)
      integer, intent(in) :: x
    end function int_function
  end interface

contains

  ! procedures go here

end module mapping
```

The interface repeats the first line and the declarations of a function, without its body.
`int_function` is the name of the interface, not of a real function.

## Passing a procedure

A `procedure` declaration declares an argument with that interface.
Inside the procedure, the argument is called like any other function:

```fortran
function apply_to_all(f, values) result(results)
  procedure(int_function) :: f
  integer, intent(in) :: values(:)
  integer :: results(size(values))
  integer :: i

  do i = 1, size(values)
    results(i) = f(values(i))
  end do
end function apply_to_all
```

The caller passes the name of a function, without parentheses or arguments:

```fortran
integer function square(x)
  integer, intent(in) :: x

  square = x * x
end function square

! apply_to_all(square, [1, 2, 3])   ! => [1, 4, 9]
```

The function passed must match the interface: the same number of arguments, with the same types and intents, and the same type of result.
The names of the arguments do not matter.
Otherwise, the call is a compile error.

A function with the `elemental` prefix cannot be passed, and neither can most built-in functions.
Write an ordinary function to pass instead.
