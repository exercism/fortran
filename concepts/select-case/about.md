# About

## The `select case` construct

When one value must be compared with several constants, a long chain of `else if` blocks, from the [Conditionals concept][concept-conditionals], can be replaced by a [`select case` construct][web-wikibooks-select-case]:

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

! days_in_month(2)   ! => 28
! days_in_month(9)   ! => 30
! days_in_month(13)  ! => 0
```

The value in parentheses after `select case` is the *selector*.
Fortran finds the `case` whose values match the selector, runs its block, and then goes on after `end select`.

- A `case` can list several values, separated by commas.
- `case default` runs when no other `case` matches.
  It is optional, and can come anywhere, though it is usually last.
- If no `case` matches and there is no `case default`, nothing runs, and that is not an error.

`end select` can also be written `endselect`.

### No fall-through

Unlike the `switch` statement of C and JavaScript, and Java's traditional `switch`, a `select case` never runs on from one block into the next, so there is no `break` to forget.
To run the same code for several values, list them in one `case`.

## Ranges

A `case` can also match a range of values, written with a colon, with both ends included.
Either end can be left out, to match everything below or above a value:

```fortran
function grade(score) result(letter)
  integer, intent(in) :: score
  character :: letter

  select case (score)
  case (90:)
    letter = "A"     ! 90 or more
  case (80:89)
    letter = "B"
  case (70:79)
    letter = "C"
  case (:69)
    letter = "F"     ! 69 or less
  end select
end function grade

! grade(85)  ! => "B"
! grade(10)  ! => "F"
```

Values and ranges can be mixed in one `case`, as in `case (1, 5:9)`.

## What can be selected

The selector must be an `integer`, a `character` or a `logical`.
A `real` or `double precision` selector is a compile error:

```text
Error: Argument of SELECT statement at (1) cannot be REAL(4)
```

A `real` value in a `case` is an error too: `Expression in CASE selector at (1) cannot be REAL(4)`.

To choose by ranges of a floating-point value, use `if` and `else if` instead.

The values in each `case` must be constants: literals, or `parameter` constants from the [Basics concept][concept-basics].
A variable is not allowed there.

### Strings

A string selector is compared with each value as `==` would compare it, from the [Strings concept][concept-strings], so blanks at the end make no difference:

```fortran
integer function weekday_number(day)
  character(len=*), intent(in) :: day

  select case (day)
  case ("monday")
    weekday_number = 1
  case ("tuesday")
    weekday_number = 2
  case ("saturday", "sunday")
    weekday_number = 0
  case default
    weekday_number = -1
  end select
end function weekday_number

! weekday_number("tuesday")  ! => 2
! weekday_number("Monday")   ! => -1, since case matters
```

A range of strings compares them by their character codes, from the [Characters concept][concept-characters], which are almost always ASCII.
This suits single characters:

```fortran
select case (c)
case ("a":"z")
  description = "lowercase"
case ("A":"Z")
  description = "uppercase"
case ("0":"9")
  description = "digit"
case default
  description = "other"
end select
```

### Logicals

A `logical` selector can only be `.true.` or `.false.`, and ranges are not allowed:

```fortran
select case (is_open)
case (.true.)
  ! ...
case (.false.)
  ! ...
end select
```

This is allowed, but an `if` with an `else` says the same more simply.

## No overlaps

No value may match more than one `case`.
The compiler checks this, so overlapping values are a compile error:

```fortran
select case (n)
case (1:5)
  ! ...
case (3)    ! Error: CASE label at (1) overlaps with CASE label at (2)
  ! ...
end select
```

So, unlike an `else if` chain, the order of the `case` blocks never changes the result.

## `select case` or `if`?

`select case` is clearer when every test compares the same value with constants.
`if` is needed when the tests involve different values, comparisons between variables, or floating-point numbers.

The two often work together, with an `if` inside a `case`:

```fortran
select case (score)
case (12:16)
  if (bonus > 0) then
    ! ...
  end if
case default
  ! ...
end select
```

## Naming a `select case`

Like an `if` construct, a `select case` can be given a name, which must then follow its `end select`, and may follow each `case`:

```fortran
check_size: select case (n)
case (1:5) check_size
  ! ...
case default check_size
  ! ...
end select check_size
```

[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-characters]: https://exercism.org/tracks/fortran/concepts/characters
[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
[web-wikibooks-select-case]: https://en.wikibooks.org/wiki/Fortran/Fortran_control#case_(switch)
