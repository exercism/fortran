# Introduction

## Errors

Fortran has no exceptions: there is no `try` and `catch`, as in Python, Java and JavaScript.
Instead, a procedure that can fail reports what happened through an argument, a *status*, and the caller checks it after the call.

### Status arguments

A status is usually an `integer, intent(out)` argument of a subroutine.
By convention, `0` means that all went well, and each other value stands for one kind of failure.

Named constants, declared with `parameter` as in the [Basics concept][concept-basics], give each value a name, so that neither the procedure nor its callers need to remember the numbers:

```fortran
module bank
  implicit none

  integer, parameter :: success = 0
  integer, parameter :: invalid_amount = 1
  integer, parameter :: insufficient_funds = 2

contains

  subroutine withdraw(balance, amount, status)
    integer, intent(inout) :: balance
    integer, intent(in) :: amount
    integer, intent(out) :: status

    if (amount <= 0) then
      status = invalid_amount
    else if (amount > balance) then
      status = insufficient_funds
    else
      balance = balance - amount
      status = success
    end if
  end subroutine withdraw

end module bank
```

- Set the status on every path through the procedure, including the successful one.
- When the procedure fails, leave its other results unchanged, as `withdraw` leaves `balance` alone.

The caller checks the status after the call, and decides what to do:

```fortran
integer :: balance, status

balance = 100
call withdraw(balance, 30, status)
! status => success, balance => 70

call withdraw(balance, 500, status)
! status => insufficient_funds, balance => 70

if (status /= success) then
  ! handle the failure
end if
```

Nothing forces the caller to look at the status, so remember to check it.

### Messages

A status suits a program, which has to decide what to do, but a person needs words.
A function can turn a status into a message, with a `select case` construct, from the [Select Case concept][concept-select-case], and a `character(len=:), allocatable` result, from the [Strings concept][concept-strings]:

```fortran
function status_message(status) result(message)
  integer, intent(in) :: status
  character(len=:), allocatable :: message

  select case (status)
  case (success)
    message = "success"
  case (insufficient_funds)
    message = "not enough money in the account"
  case default
    message = "something went wrong"
  end select
end function status_message
```

A subroutine can pass back a message through a `character(len=:), allocatable, intent(out)` argument.
Such an argument has no value when the subroutine starts, so give it one, such as `""`, before reading it or adding to it.

### Errors from `read`

A `read` from a string, from the [String Formatting concept][concept-string-formatting], stops the program if the text is not a number.
With `iostat=`, it reports a status instead, which is `0` if all went well:

```fortran
character(len=10) :: text
integer :: n, status

text = "17 cm"
read(text, *, iostat=status) n   ! status => 0, n => 17

text = "tall"
read(text, *, iostat=status) n   ! status is not 0, and n has no useful value
```

### Stopping the program

`error stop` ends the whole program at once, and reports an error:

```fortran
error stop "the account file is missing"
```

Use it only for errors that the program cannot recover from.
A procedure that others call should report a status instead, and let the caller decide.

On this track, `error stop` ends the test run, so no later tests run; the tests never expect it.

[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-select-case]: https://exercism.org/tracks/fortran/concepts/select-case
[concept-string-formatting]: https://exercism.org/tracks/fortran/concepts/string-formatting
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
