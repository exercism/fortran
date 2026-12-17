# About

Fortran has no exceptions.
There is no `try` and `catch`, as in Python, Java, JavaScript, C++ and Julia, and no way for one procedure to pass an error up to whichever caller wants to handle it.

Instead, a procedure that can fail does one of two things:

- it reports the failure through an argument, a *status*, which the caller checks after the call;
- or it stops the whole program, with `error stop`.

Fortran's own statements work the same way: `allocate`, `deallocate`, `read` and `write` stop the program when they fail, unless they are given a status argument.

## Status arguments

The usual way to report an error is an `integer, intent(out)` argument, from the [Subroutines concept][concept-subroutines], that is `0` when all went well, and some other value for each kind of failure:

```fortran
subroutine withdraw(balance, amount, status)
  integer, intent(inout) :: balance
  integer, intent(in) :: amount
  integer, intent(out) :: status

  if (amount <= 0) then
    status = 1
  else if (amount > balance) then
    status = 2
  else
    balance = balance - amount
    status = 0
  end if
end subroutine withdraw
```

The caller checks the status after every call, and decides what to do:

```fortran
integer :: balance, status

balance = 100
call withdraw(balance, 30, status)    ! status => 0, balance => 70
call withdraw(balance, 500, status)   ! status => 2, balance => 70
```

- The procedure must set the status on every path through it, including the successful one.
- It should leave its other results unchanged, or set them to something harmless, when it fails, as `withdraw` leaves `balance` alone.
- Nothing forces the caller to look at the status.
  An unchecked status is an error that goes unnoticed, which is the main weakness of this style compared with exceptions.

### Named constants for error codes

Bare numbers such as `2` say nothing about what went wrong.
Named constants, declared with `parameter` as in the [Basics concept][concept-basics], give each code a name, which both the procedure and its callers use:

```fortran
module bank
  implicit none

  integer, parameter :: success = 0
  integer, parameter :: invalid_amount = 1
  integer, parameter :: insufficient_funds = 2

contains

  subroutine withdraw(balance, amount, status)
    ...
    else if (amount > balance) then
      status = insufficient_funds
    ...
  end subroutine withdraw

end module bank
```

```fortran
call withdraw(balance, 500, status)
if (status == insufficient_funds) then
  ...
end if
```

The values themselves then matter only in that they are different, and `0` for success is a convention worth keeping, since Fortran's own statements use it.

### Messages

A number suits a program, which has to decide what to do, but a person needs words.
A procedure can also set a message, or a function can turn a status into a message, much as C's `strerror` does:

```fortran
function status_message(status) result(message)
  integer, intent(in) :: status
  character(len=:), allocatable :: message

  select case (status)
  case (success)
    message = "success"
  case (invalid_amount)
    message = "the amount must be positive"
  case (insufficient_funds)
    message = "not enough money in the account"
  case default
    message = "unknown status"
  end select
end function status_message
```

`character(len=:), allocatable`, from the [Strings concept][concept-strings], lets each message have its own length.

### Optional status arguments

Fortran's own statements make their status argument optional: without it, a failure stops the program; with it, the caller handles the failure.
A procedure can do the same, with an optional argument from the [Optional Arguments concept][concept-optional-arguments]:

```fortran
subroutine withdraw(balance, amount, status)
  integer, intent(inout) :: balance
  integer, intent(in) :: amount
  integer, intent(out), optional :: status
  integer :: result_status

  ! ... set result_status, as before ...

  if (present(status)) then
    status = result_status
  else if (result_status /= success) then
    error stop "withdraw failed"
  end if
end subroutine withdraw
```

## `error stop`

`error stop` ends the program at once, and reports an error:

```fortran
error stop "sensor is broken"
```

GFortran prints `ERROR STOP sensor is broken`, with a backtrace when the program was compiled with `-fbacktrace`, and the program ends with a non-zero exit status, which tells the operating system, or a script, that it failed.
`error stop` can also take an integer, such as `error stop 3`, which GFortran uses as the exit status.

`stop`, in contrast, ends the program normally, with an exit status of `0`.

`error stop` is new in Fortran 2008.
In Fortran 2008, a pure procedure, from the [Elemental Procedures concept][concept-elemental-procedures], may not contain it; Fortran 2018 allows it.

Use `error stop` for errors that the program cannot recover from, such as a broken assumption that means a bug.
A procedure in a module that others use should usually report an error instead, and let the caller decide.

### Tests and `error stop`

On this track, `error stop` ends the test run, so no later tests are run and the results are incomplete.
The tests therefore never check that a solution stops, and the exercises report errors with status arguments instead.

## `stat` and `errmsg`

`allocate` and `deallocate`, from the [Allocatable Arrays concept][concept-allocatable-arrays], stop the program if they fail.
With `stat=`, they set an integer instead: `0` on success, and a positive value on failure.
`errmsg=` also sets a message, in a character variable:

```fortran
integer, allocatable :: a(:)
integer :: status
character(len=100) :: message

allocate(a(2))
allocate(a(3), stat=status, errmsg=message)
! status => 5014 in GFortran, which is not 0
! message => "Attempt to allocate an allocated object"
```

- The nonzero values depend on the compiler, so compare `stat` only with `0`.
- `errmsg` is changed only when there is an error, so do not read it after a success.
- A message longer than the variable is cut short.

## `iostat` and `iomsg`

`read` and `write`, including reading a number from a string as in the [String Formatting concept][concept-string-formatting], take `iostat=` and `iomsg=`:

```fortran
character(len=10) :: text
integer :: n, status
character(len=100) :: message

text = "forty"
read(text, *, iostat=status, iomsg=message) n
! status => 5010 in GFortran, a positive value
! message => "Bad integer for item 1 in list input"
```

`iostat` is `0` on success, positive for an error, and negative at the end of a file or a string.
The standard module `iso_fortran_env` names the end-of-file value `iostat_end`.
A `use` statement brings in names from a module, as the tests do with your solution's module; `intrinsic` says that the module comes with the compiler, and `only:` names the parts wanted:

```fortran
use, intrinsic :: iso_fortran_env, only: iostat_end
```

The [File I/O concept][concept-file-io] uses `iostat=` to find the end of a file.

## Errors that Fortran does not report

Some mistakes give a wrong result, or crash the program, without any status at all:

- An index outside an array, unless the program is compiled with GFortran's `-fcheck=bounds`, as the [Arrays concept][concept-arrays] explains.
- Integer overflow, which gives a wrong value, as the [Array Operations concept][concept-array-operations] explains for `sum` and `product`.
- Integer division by zero, which, on most computers, crashes a GFortran program with `SIGFPE: Floating-point exception`.
- Division of a `real` or `double precision` number by zero, which gives `Infinity`, or `NaN` ("not a number") for `0.0 / 0.0`, and carries on.

Where such a mistake is possible, check the values before using them, and report a status.

## Further reading

- [Fortran Wiki: Error handling][web-fortran-wiki-error-handling]
- [Intel Fortran: `STOP` and `ERROR STOP`][web-intel-stop]
- [Intel Fortran: `ALLOCATE`][web-intel-allocate]
- [GNU Fortran manual: `ISO_FORTRAN_ENV`][ref-gfortran-iso-fortran-env]

[concept-allocatable-arrays]: https://exercism.org/tracks/fortran/concepts/allocatable-arrays
[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-elemental-procedures]: https://exercism.org/tracks/fortran/concepts/elemental-procedures
[concept-file-io]: https://exercism.org/tracks/fortran/concepts/file-io
[concept-optional-arguments]: https://exercism.org/tracks/fortran/concepts/optional-arguments
[concept-string-formatting]: https://exercism.org/tracks/fortran/concepts/string-formatting
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
[concept-subroutines]: https://exercism.org/tracks/fortran/concepts/subroutines
[ref-gfortran-iso-fortran-env]: https://gcc.gnu.org/onlinedocs/gfortran/ISO_005fFORTRAN_005fENV.html
[web-fortran-wiki-error-handling]: https://fortranwiki.org/fortran/show/Error+handling
[web-intel-allocate]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/allocate-statement.html
[web-intel-stop]: https://www.intel.com/content/www/us/en/docs/fortran-compiler/developer-guide-reference/2025-0/stop-and-error-stop.html
