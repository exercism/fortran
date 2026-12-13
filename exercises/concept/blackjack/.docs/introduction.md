# Introduction

## Select Case

### The `select case` construct

When one value must be compared with several constants, a `select case` construct is often clearer than a chain of `else if` blocks, from the [Conditionals concept][concept-conditionals]:

```fortran
integer function days_in_month(month)
  integer, intent(in) :: month

  select case (month)
  case (2)
    days_in_month = 28
  case (4, 6, 9, 11)
    days_in_month = 30
  case (1, 3, 5, 7, 8, 10, 12)
    days_in_month = 31
  case default
    days_in_month = 0
  end select
end function days_in_month

! days_in_month(9)   ! => 30
! days_in_month(13)  ! => 0
```

The value after `select case` is the *selector*.
Fortran runs the block of the `case` whose values match it, then goes on after `end select`.

- A `case` can list several values, separated by commas.
- `case default` runs when no other `case` matches.
  Without it, if nothing matches, nothing runs.
- Unlike the `switch` of C and JavaScript, and Java's traditional `switch`, one block never runs on into the next, so there is no `break`.
- No value may appear in more than one `case`: the compiler reports an error.

### Ranges

A `case` can match a range of values, written with a colon, with both ends included.
Either end can be left out:

```fortran
select case (score)
case (90:)
  letter = "A"     ! 90 or more
case (80:89)
  letter = "B"
case (:79)
  letter = "C"     ! 79 or less
end select
```

### Strings

The selector must be an `integer`, a `character` or a `logical`, not a floating-point number.
A string selector is compared with each value as `==` would compare it, from the [Strings concept][concept-strings]:

```fortran
select case (day)
case ("saturday", "sunday")
  is_weekend = .true.
case default
  is_weekend = .false.
end select
```

The values in each `case` must be constants, such as literals: a variable is not allowed.

[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
