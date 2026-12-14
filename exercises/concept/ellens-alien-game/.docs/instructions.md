# Instructions

Ellen is making a game where the player has to fight aliens.
She has just learned about type-bound procedures, and is eager to use them in her program.

To Ellen's delight, you have offered to help, and she has given you the task of programming the aliens that the player has to fight.

The file `ellens_alien_game.f90` declares an empty type, `alien`, with its bindings.
The procedures are declared below it: each bound procedure has its passed object, `self`, and `new_alien` is an ordinary function.
Your job is to add the components of the type, and to write the body of each procedure.

## 1. Create an alien

Add three components to the `alien` type, all of them `integer`:

- `x_coordinate` and `y_coordinate`, the alien's position;
- `health`, which starts at `3` for every alien.

All three components must be private, so that the rest of Ellen's game can change them only through the procedures of the type.

Then complete three functions:

- `new_alien` takes two `integer` arguments, `x` and `y`, and returns a new `alien` at those coordinates, with a health of `3`.
  It is an ordinary function, not a binding.
- `get_health` is bound to the type, and returns the alien's health, an `integer`.
- `get_coordinates` is bound to the type, and returns the alien's coordinates as an array of two `integer` values, `x_coordinate` first.

The placeholder in `new_alien`, `alien()`, compiles only while the type is still empty, so replace it when you add the components.

```fortran
type(alien) :: ellen

ellen = new_alien(2, 0)
ellen%get_coordinates()
! => [2, 0]
ellen%get_health()
! => 3
```

## 2. Hit an alien

Complete the subroutine `hit`, which takes away `1` from the alien's health.
The health must never drop below `0`.

```fortran
ellen = new_alien(0, 0)
call ellen%hit()
ellen%get_health()
! => 2
```

## 3. Check if an alien is alive

Complete the function `is_alive`, which returns `.true.` if the alien's health is above `0`, and `.false.` otherwise.

```fortran
ellen = new_alien(0, 0)
call ellen%hit()
call ellen%hit()
ellen%get_health()
! => 1
ellen%is_alive()
! => .true.
call ellen%hit()
ellen%is_alive()
! => .false.
```

## 4. Teleport an alien

In Ellen's game, the aliens can teleport!
Complete the subroutine `teleport`, which takes two `integer` arguments, `x_new` and `y_new`, and moves the alien to those coordinates.

```fortran
call ellen%teleport(5, -4)
ellen%get_coordinates()
! => [5, -4]
```

## 5. Detect a collision

If the aliens can be hit by something, then they need to be able to detect when such a collision might occur.
Complete the function `collision_detection`, which takes another `alien`, `other`, and returns `.true.` if the two aliens have the same coordinates, and `.false.` otherwise.

```fortran
type(alien) :: lrrr, ndnd

lrrr = new_alien(3, 6)
ndnd = new_alien(-2, 12)
lrrr%collision_detection(ndnd)
! => .false.

call ndnd%teleport(3, 6)
ndnd%collision_detection(lrrr)
! => .true.
```
