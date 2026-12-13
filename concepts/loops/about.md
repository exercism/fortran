# About

Fortran has one keyword for loops, `do`, in [three forms][ref-fortran-loops]:

- a counted loop, `do i = first, last`, which runs a known number of times;
- `do while (condition)`, which runs while a condition is true;
- an endless `do`, which runs until a statement inside it leaves the loop.

Each loop ends with `end do`, which can also be written `enddo`.

## The counted `do` loop

A counted loop gives an `integer` variable, the *loop variable*, each value from the first to the last in turn:

```fortran
integer :: i

do i = 1, 3
  print *, i
end do
! prints 1, 2 and 3
```

Both ends are included: `do i = 1, 3` runs for 1, 2 and 3.
This differs from Python's `range(1, 3)`, which stops before 3, and from the usual `for (i = 1; i < 3; i++)` in C, Java and JavaScript.

The loop variable must be declared, like any other variable, and must be an `integer`.
Older Fortran allowed a `real` loop variable, but Fortran 95 deleted that feature, and GFortran rejects it with `-std=f2008`.

A loop is the usual way to build up a result, step by step:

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
! factorial(0)  ! => 1
```

### The step

A third number, the *step*, sets how much the loop variable changes each time.
It can be negative, to count down.
These examples show only the first line of each loop, without its body and `end do`:

```fortran
do i = 1, 10, 4    ! i is 1, 5 and 9
do i = 10, 1, -3   ! i is 10, 7, 4 and 1
```

The loop stops before the loop variable passes the last value, so the last value is not always reached.
A step of zero is an error.

### How many times?

Fortran works out the number of times round the loop once, before the loop starts.
If the first value is already past the last, as in `do i = 5, 1`, the loop runs zero times, and GFortran warns about it when the bounds are constants.
This is how `factorial(0)` above returns 1: `do i = 2, 0` does nothing.

Since the count is fixed at the start, changing a variable used in the bounds inside the loop does not change the number of times round:

```fortran
n = 3
do i = 1, n
  n = 10   ! the loop still runs 3 times
end do
```

The loop variable itself cannot be changed inside the loop: `i = i + 1` in the loop body is a compile error.

After the loop has finished normally, the loop variable holds the first value that was not used: `4` after `do i = 1, 3`, and `-2` after `do i = 10, 1, -3`.
Code that relies on this is hard to read, so it is better avoided.

## The `do while` loop

A `do while` loop tests its condition before each time round, and stops as soon as it is false:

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
! steps_to_one(1)  ! => 0
```

`start` has `intent(in)`, so the function cannot change it, and works on a copy, `n`, instead.

As with `if`, the condition is in parentheses, and must be a `logical`.
If it is false at the start, the body never runs.

Make sure that something in the body eventually makes the condition false, or the loop never ends.

Fortran has no loop that tests its condition at the end, like `do { ... } while (...)` in C, Java and JavaScript.
Use an endless `do` with an `exit` at the end instead.

## The endless `do` loop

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
! next_multiple_of_7(14)  ! => 21
```

This is useful when the test to stop falls naturally in the middle of the body, rather than at the start.

## `exit` and `cycle`

Two statements change the course of a loop of any form:

- `exit` leaves the loop at once, and the program goes on after its `end do`, like `break` in C, Java, JavaScript and Python;
- `cycle` skips the rest of the body, and goes on to the next time round, like `continue` in those languages.

```fortran
total = 0
do i = 1, 10
  if (mod(i, 3) == 0) cycle   ! skip 3, 6 and 9
  total = total + i
end do
! total => 37
```

In a function, the `return` statement from the [Basics concept][concept-basics] also leaves a loop, since it leaves the whole function.
Set the function's result before `return`.

## Named loops

When loops are nested, `exit` and `cycle` apply to the innermost loop.
To leave or continue an outer loop, give it a name, as for the named `if` constructs of the [Conditionals concept][concept-conditionals]:

```fortran
search: do i = 1, 9
  do j = 1, 9
    if (i * j == 42) exit search
  end do
end do search
! i => 6, j => 7
```

The name goes before `do`, followed by a colon, and again after `end do`.
`exit search` leaves both loops; a plain `exit` would leave only the inner one.

`cycle` with a name goes on to the next time round the named loop:

```fortran
outer: do i = 1, 3
  inner: do j = 1, 3
    if (j > i) cycle outer
    ! ...
  end do inner
end do outer
```

Naming every loop in a nest can make long code easier to follow, even where no `exit` or `cycle` needs the names.

Since Fortran 2008, `exit` with a name can also leave a named `if` construct, though not `cycle`.

## Loops and arrays

Loops are often used to go through the elements of an array, which the [Arrays concept][concept-arrays] explains.
But Fortran can also work on whole arrays at once, without a loop, as the [Array Operations concept][concept-array-operations] shows, and that is often clearer and faster.

Fortran 2008 also has a `do concurrent` loop, which tells the compiler that the times round the loop do not depend on each other, so that it can run them in any order.
This syllabus does not cover it.

## Old-style loops

Old code may end a loop at a numbered statement, rather than with `end do`:

```fortran
      do 10 i = 1, 3
        print *, i
   10 continue
```

This form is obsolescent since Fortran 2018.
In new code, always use `end do`.

[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[ref-fortran-loops]: https://fortran-lang.org/learn/quickstart/operators_control_flow/#loop-constructs-do
