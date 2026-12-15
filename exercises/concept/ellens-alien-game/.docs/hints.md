# Hints

## General

- The bindings and the passed objects of tasks 1 to 5 are already declared: inside each procedure, `self` is the alien that the procedure was called on.
- `%` picks out a component of `self`, as it does for any value of a derived type, from the [Derived Types concept][concept-derived-types].

## 1. Create an alien

- Each component needs the `private` attribute in its declaration, as in the introduction.
- A component can have a default value, given in its declaration, as the [Derived Types concept][concept-derived-types] shows.
- Code in the module can still use the private components, so `new_alien` can set them one by one on its result.
- The result of `new_alien` starts with the default values of its components, like any variable of the type, so only the components without a default need setting.
- An array constructor, from the [Arrays concept][concept-arrays], builds the array of coordinates.

## 2. Hit an alien

- The passed object is `intent(inout)`, so the subroutine can change the caller's alien, as with any `intent(inout)` argument from the [Subroutines concept][concept-subroutines].
- An `if` statement, or the `max` function from the [Numbers concept][concept-numbers], keeps the health from dropping below `0`.

## 3. Check if an alien is alive

- A comparison is already a `logical` value, which the function can return directly.

## 4. Teleport an alien

- Change both coordinates of `self`.

## 5. Detect a collision

- `other` is an alien too, so its components can be read with `%` as well, since `collision_detection` is in the same module as the type.
- `.and.`, from the [Booleans concept][concept-booleans], combines two comparisons.

## 6. Move a fleet

- A binding is a line in the `contains` part of the type, and its subroutine goes with the other procedures of the module.
- `teleport` has the form that `move_by` needs: a passed object declared with `class`, and two `integer` arguments.
- Procedures of the type can call each other through `self`, so `move_by` can use `teleport`.
- `aliens(i)` is a single alien, so `%` can follow it directly, as in `aliens(i)%get_health()`.
- A counted `do` loop, from the [Loops concept][concept-loops], visits each alien in the array.

[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
[concept-booleans]: https://exercism.org/tracks/fortran/concepts/booleans
[concept-derived-types]: https://exercism.org/tracks/fortran/concepts/derived-types
[concept-loops]: https://exercism.org/tracks/fortran/concepts/loops
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[concept-subroutines]: https://exercism.org/tracks/fortran/concepts/subroutines
