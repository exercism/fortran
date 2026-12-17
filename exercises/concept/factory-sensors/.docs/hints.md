# Hints

## General

- Use the named constants declared at the top of `factory_sensors.f90`, not the numbers they stand for.
- Every subroutine must set its `intent(out)` results on every path through it, including when all is well.

## 1. Check the humidity level of the room

- An `if` construct, from the [Conditionals concept][concept-conditionals], chooses between the two statuses.
- 70% itself is not too high.

## 2. Check for overheating

- There are three outcomes, so an `if` construct needs an `else if`.
- Both -273 and 500 are valid temperatures.

## 3. Describe a status

- A `select case`, from the [Select Case concept][concept-select-case], can have one `case` for each named constant.
- A `character(len=:), allocatable` result, from the [Strings concept][concept-strings], is exactly as long as the string assigned to it, so it has no blanks at the end.

## 4. Monitor the machine

- Call the subroutines from tasks 1 and 2, each with a local `integer` variable for its status, and the function from task 3 for the messages.
- Start with an empty message, and add to it with `//` for each failed check.
- `len` tells you whether the message is still empty, and so whether a `"; "` is needed before the next part.

[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[concept-select-case]: https://exercism.org/tracks/fortran/concepts/select-case
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
