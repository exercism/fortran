# Hints

## General

- A `warrior` and a `wizard` have every component and binding of `fighter`, so `self%character_type` works on either of them.
- A dummy argument declared `class(fighter)` accepts a `warrior` or a `wizard`.

## 1. Describe a character

- A deferred-length string, from the [Strings concept][concept-strings], takes the length of whatever is assigned to it.
- `new_warrior` and `new_wizard` can set the inherited component on their result, as for any component, from the [Derived Types concept][concept-derived-types].
- `//` joins two strings.

## 2. Make characters not vulnerable by default

- Every character inherits this function, unless its type overrides the binding.

## 3. Let wizards prepare a spell

- A component can have a default value, as the [Derived Types concept][concept-derived-types] shows.
- An override binds a new procedure under the same name as the inherited binding, in the `contains` part of the extended type.
- The overriding function takes the same arguments as `vulnerable`, except that its passed object is declared `class(wizard)`, so that it can read the wizard's own component.
- Once the override is in place, `vulnerable` works for a wizard in a `class(fighter)` variable as well: the wizard's own version runs.

## 4. Calculate the damage points of a wizard

- An `if` construct, from the [Conditionals concept][concept-conditionals], chooses between the two values.

## 5. Calculate the damage points of a warrior

- The opponent can be any character, so ask it whether it is vulnerable, by calling its `vulnerable` binding.
- The binding of the opponent's own type runs, so a wizard's override from task 3 decides for a wizard.

[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[concept-derived-types]: https://exercism.org/tracks/fortran/concepts/derived-types
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
