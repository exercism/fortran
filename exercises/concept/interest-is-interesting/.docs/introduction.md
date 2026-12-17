# Introduction

## Loops

Fortran has one keyword for loops, `do`, in three forms.
Each loop ends with `end do`.

### The counted `do` loop

A counted loop gives an `integer` variable, the *loop variable*, each value from the first to the last in turn.
The loop variable must be declared, like any other variable.

```fortran
integer function factorial(n)
  integer, intent(in) :: n
  integer :: i

  factorial = 1
  do i = 2, n
    factorial = factorial * i
  end do
end function factorial

! factorial(5)  ! => 120
```

Inside the function, its name works like an ordinary variable: `factorial = factorial * i` reads the result so far, then changes it.

Set a starting value with an assignment, as `factorial = 1` does here, and not in a declaration.
A variable declared as `integer :: total = 0` gets that value only once, before the program starts, and then keeps its value from one call of the function to the next, so the second call does not start from 0.

Both ends are included: `do i = 2, 5` runs for 2, 3, 4 and 5.
If the first value is already past the last, as in `do i = 2, 1`, the loop runs zero times.

A third number, the *step*, sets how much the loop variable changes each time.
These examples show only the first line of each loop, without its body and `end do`:

```fortran
do i = 1, 10, 4    ! i is 1, 5 and 9
do i = 10, 1, -3   ! i is 10, 7, 4 and 1
```

The loop variable cannot be changed inside the loop.

### The `do while` loop

A `do while` loop tests its condition before each repetition, and stops as soon as it is false.
If the condition is false at the start, the body never runs.

```fortran
integer function steps_to_one(start)
  integer, intent(in) :: start
  integer :: n

  n = start
  steps_to_one = 0
  do while (n /= 1)
    if (mod(n, 2) == 0) then
      n = n / 2
    else
      n = 3 * n + 1
    end if
    steps_to_one = steps_to_one + 1
  end do
end function steps_to_one

! steps_to_one(6)  ! => 8
```

`start` has `intent(in)`, so the function cannot change it, and works on a copy, `n`, instead.

### The endless `do` loop, `exit` and `cycle`

A `do` with nothing after it runs until an `exit` statement leaves it:

```fortran
integer function next_multiple_of_7(n)
  integer, intent(in) :: n

  next_multiple_of_7 = n + 1
  do
    if (mod(next_multiple_of_7, 7) == 0) exit
    next_multiple_of_7 = next_multiple_of_7 + 1
  end do
end function next_multiple_of_7

! next_multiple_of_7(10)  ! => 14
```

`exit` leaves a loop at once, like `break` in C, Java, JavaScript and Python.
`cycle` skips the rest of the body, and goes on to the next repetition, like `continue` in those languages.
Both work in loops of every form:

```fortran
total = 0
do i = 1, 10
  if (mod(i, 3) == 0) cycle   ! skip 3, 6 and 9
  total = total + i
end do
! total => 37
```
