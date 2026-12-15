# Hints

## General

- Each component is declared inside its type like a variable, but without `intent`.
- `%` picks out a component, and `%` again picks out a component of a component.
- Define each type in its own task: the placeholder in each `create_` function compiles only while its type is still empty.
- As in the [Basics concept][concept-basics], a long statement can continue over several lines, with an `&` at the end of each line but the last.

## 1. Define the coach

- A deferred-length string, from the [Strings concept][concept-strings], takes the length of whatever is assigned to it, so it has no blanks at the end.
- The name of a type is also its structure constructor, which takes a value for each component, in the order of the type's definition.
- An `if` construct, from the [Conditionals concept][concept-conditionals], chooses between the two descriptions, and `//` joins strings.

## 2. Define the stats

- Two `integer` values divided by each other give an `integer`, as the [Numbers concept][concept-numbers] explains, so make one of the numbers `double precision` first.

## 3. Define the team

- A component can be of a derived type, declared with `type(...)` as a variable is.
- `describe_team` can call `describe_coach`.

## 4. Replace the coach

- An `intent(inout)` argument, from the [Subroutines concept][concept-subroutines], lets the subroutine change the caller's team.
- A whole component, even one of a derived type, can be assigned in one statement.
- Change only that component: a bug in GFortran can lose the team's name if you build a new `team` from parts of `club`, and assign it to `club` itself.

## 5. Check for the same team

- `==` does not work on derived types, so compare the components one by one.
- `==` does not work on `logical` values either: the [Booleans concept][concept-booleans] has the operator that does.

## 6. Check if you should root for a team

- Each rule is a `logical` expression, and `.or.` combines them.

[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-booleans]: https://exercism.org/tracks/fortran/concepts/booleans
[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
[concept-subroutines]: https://exercism.org/tracks/fortran/concepts/subroutines
