# Introduction

## Optional Arguments

### Optional arguments

The `optional` attribute marks an argument that the caller may leave out.
The built-in function `present` tells the procedure whether the caller gave it:

```fortran
integer function area(width, height)
  integer, intent(in) :: width
  integer, intent(in), optional :: height

  if (present(height)) then
    area = width * height
  else
    area = width * width
  end if
end function area

! area(3, 5)   ! => 15
! area(3)      ! => 9, a square
```

Optional arguments usually come after the required ones.

An argument that the caller left out does not exist, so never read it or set it without checking `present` first.
The compiler does not catch this mistake, and with GFortran the program usually crashes.

### Default values

Fortran has no syntax for a default value, as Python has with `def total(price, quantity=1)`.
Instead, use a local variable, and set it from the argument if it is present, or to the default if it is not:

```fortran
integer function total_price(price, quantity)
  integer, intent(in) :: price
  integer, intent(in), optional :: quantity
  integer :: how_many

  if (present(quantity)) then
    how_many = quantity
  else
    how_many = 1
  end if

  total_price = price * how_many
end function total_price

! total_price(250, 4)   ! => 1000
! total_price(250)      ! => 250
```

Set the default with an assignment, as here.
Do not give the local variable an initial value in its declaration, as in `integer :: how_many = 1`: a local variable with an initial value keeps its value from one call to the next, so a later call would use the last quantity given.

### Optional results

A subroutine can have an optional `intent(out)` argument, for a result that the caller may not want.
Set it only if it is present:

```fortran
subroutine split_time(total_minutes, hours, minutes)
  integer, intent(in) :: total_minutes
  integer, intent(out) :: hours
  integer, intent(out), optional :: minutes

  hours = total_minutes / 60
  if (present(minutes)) minutes = mod(total_minutes, 60)
end subroutine split_time

integer :: h, m

call split_time(135, h)      ! h => 2
call split_time(135, h, m)   ! h => 2, m => 15
```

### Keyword arguments

In a call, any argument can be given by its name inside the procedure, as `name=value`.
Keyword arguments can come in any order:

```fortran
area(width=3, height=5)   ! => 15
area(height=5, width=3)   ! => 15
```

Positional arguments can come before keyword arguments, but not after them:

```fortran
area(3, height=5)   ! => 15
area(width=3, 5)    ! compile error
```

Keywords make a call clearer, and they are the only way to give a later optional argument while leaving out an earlier one.
