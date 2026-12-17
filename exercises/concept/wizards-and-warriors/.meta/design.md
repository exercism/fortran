# Design

## Goal

Teach the `type-extension` concept: extending a type, inheriting its components and bindings, overriding a binding, abstract types with deferred bindings, and polymorphism through `class` arguments.

## Learning objectives

- Add a component to an abstract parent type, and use it from extended types and from the parent's bindings.
- Set an inherited component in a function that builds a value of an extended type.
- Write a binding of the parent type that every extension inherits.
- Override an inherited binding in an extended type: bind a new procedure under the same name, with the same arguments and a passed object of the extended type.
- Write the procedures that override a deferred binding, following its abstract interface.
- Call a binding on a `class(fighter)` argument, and rely on the binding of the argument's own type to run.

## Out of scope

- Declaring the types, `extends`, the deferred binding, its abstract interface, the overrides of the deferred binding, and `prepare_spell`'s binding: the tests do not compile without them, so the stub declares them (see **Open questions** in the roadmap).
  The student writes the one override that compilation does not need, `vulnerable` in `wizard`.
- `select type`, the parent component, `non_overridable`, and calling the parent's procedure from an override, which are in `about.md` only.
- Polymorphic variables, which the introduction only mentions: the tests use them, but the student does not need to.
- Writing an abstract interface, which belongs to the `procedure-arguments` concept: the introduction teaches how to read one.
- Private components, from the `type-bound-procedures` concept, which the exercise neither needs nor forbids.

## Concepts

- `type-extension`: `extends`, inheritance, overriding, abstract types and deferred bindings, and polymorphism.

## Prerequisites

- `type-bound-procedures`: bindings, passed objects declared with `class`, and calling with `%`; and through it `derived-types`, `subroutines`, `strings`, for the descriptions, and `conditionals`.

## Notes for maintainers

- Adapted from `csharp/wizards-and-warriors`.
  - The base type is called `fighter`, since a derived type cannot be named `character`, which is an intrinsic type.
  - C#'s task 1 overrides `ToString`; Fortran has no such method, so `describe` is an ordinary binding of `fighter`.
  - C#'s `Character` constructor takes the character type; here `new_warrior` and `new_wizard` set the inherited component, since GFortran 13 rejects a structure constructor by position when the parent type has a deferred-length string component.
  - C#'s tasks 3 and 4, preparing a spell and being vulnerable without one, are merged into task 3, since the tests cannot read the wizard's component, whose name the student chooses: they check the spell through `vulnerable`.
- The base `vulnerable`, the wizard's `damage_points` and the warrior's `damage_points` do not use one of their arguments, so GFortran warns about them, even in the exemplar.
  An overriding procedure must take the same arguments as the procedure it overrides, so the warnings cannot be avoided; the instructions say they are expected.
- The stub's base `vulnerable` returns `.true.`, so that the tests of task 2 fail on the stub.
  The three tests of task 3 that expect `.true.` pass on the stub, and the three that expect `.false.` pass once task 2 is done, before the override exists.
- The test program assigns values to a `class(fighter), allocatable` variable, which is Fortran 2008, to check that each binding dispatches on the type of the value.
- The tests declare their characters with names that start with `test_`, so that they cannot clash with names in the student's module.
