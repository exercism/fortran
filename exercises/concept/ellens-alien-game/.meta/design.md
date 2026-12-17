# Design

## Goal

Teach the `type-bound-procedures` concept: procedures bound to a type, the passed object declared with `class`, calling procedures with `%`, and private components reached only through the type's procedures.

## Learning objectives

- Add components to a type that already has bindings, and make them `private`.
- Write a function that builds a value of a type with private components, since the structure constructor cannot be used for them outside the module.
- Write type-bound functions that read the passed object, `self`, declared `class(...), intent(in)`.
- Write type-bound subroutines that change the passed object, declared `class(...), intent(inout)`.
- Call type-bound procedures with `%`, with `call` for subroutines, and pass another value of the type as an argument.
- Write a binding and its procedure from scratch, and call a binding from inside the module.
- Keep a private component valid, here a health that never drops below `0`.

## Out of scope

- Writing the bindings and the passed-object declarations in tasks 1 to 5: the stub declares them, and every procedure's arguments, since a test that calls a binding the type lacks is a compile error that fails every test (see **Open questions** in the roadmap).
  The introduction teaches how to write them, and the instructions point them out.
- Renaming bindings with `=>`, `pass`, `nopass`, private bindings, elemental bindings and private module procedures, which are in the introduction or `about.md` only.
- Checking that the components are private: a test cannot check for a compile error.
- Generic interfaces that give the constructor function the name of the type, from the `operator-overloading` concept.
- Type extension, which has its own concept.

## Concepts

- `type-bound-procedures`: bindings, the passed object, calling with `%`, and private components.

## Prerequisites

- `derived-types`: defining components with default values, and `%`; and through it `subroutines`, for `intent(inout)`, `arrays`, for the coordinates, and `numbers`, `booleans` and `conditionals`.

## Notes for maintainers

- Adapted from `cpp/ellens-alien-game`, itself forked from `python/ellens-alien-game`.
  - C++'s constructor becomes `new_alien`, an ordinary function, since the structure constructor cannot set private components outside the module.
  - C++ reads the public `x_coordinate` and `y_coordinate` directly.
    Here the stub's type is empty, so the tests cannot read components, whose declarations the student writes: they read the coordinates through `get_coordinates`, which returns both as an array, so that `assert_equal` compares them in one test.
    So all three components are private.
  - C++'s `hit` and `teleport` return `true`, for shields and teleport-blocking bombs that do not exist yet; here they are subroutines, since a function that changes its argument is poor style in Fortran.
- The stub's placeholder in `new_alien` is the empty structure constructor, `alien()`, which stops compiling once the type has components without default values; the instructions say to replace it in task 1.
- Task 6 is new (see **Untested syntax in stubs** in the roadmap): the student writes the binding `move_by` from scratch, and the tests call only `move_fleet`, an ordinary subroutine which the stub declares, so that the stub compiles.
  A `move_fleet` that changes the components directly would also pass, so the instructions ask for the binding.
- The binding names avoid the component names, since a binding cannot have the same name as a component: hence `get_health`.
- The tests declare their aliens with names that start with `test_`, so that they cannot clash with names in the student's module.
- The stub's placeholders return `-1`, `[-1, -1]` and `.false.`; the five tests that expect `.false.` (two in task 3, three in task 5) pass on the stub.
  Calls to the `hit` and `move_fleet` stubs do nothing, and every test of task 6 fails on the stub.
