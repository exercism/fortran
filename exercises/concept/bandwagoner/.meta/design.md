# Design

## Goal

Teach the `derived-types` concept: defining types with components, building values with structure constructors, reaching components with `%`, nesting types, and passing types to and from procedures.

## Learning objectives

- Define a derived type, with components of intrinsic types, including a deferred-length string.
- Define a type with components of other derived types.
- Build a value with a structure constructor.
- Read components, and components of components, with `%`.
- Pass a derived type to a function, and return one from it.
- Change a component of an `intent(inout)` argument in a subroutine.
- Compare two values of a derived type component by component, since `==` does not work on them.

## Out of scope

- Default values of components, arrays of a type, printing a type, and copying, which are in `about.md` only.
- Keyword arguments in structure constructors, which the exercise allows but does not need.
- Type-bound procedures, private components, extension and defined operators, which have their own concepts.

## Concepts

- `derived-types`: defining types, components, structure constructors, `%`, nested types, and types as arguments and results.

## Prerequisites

- `string-formatting`, and through it `subroutines`, for `intent(inout)` arguments, `strings`, for the names and descriptions, `numbers`, for the percentage, `booleans` and `conditionals`.
  No task needs formatting; `string-formatting` is a prerequisite only because of the order of the syllabus.

## Notes for maintainers

- Adapted from `fsharp/bandwagoner`, as the Scheme track did.
  F#'s task 1, defining the three records, and tasks 2 to 4, the three `create` functions, become tasks 1 to 3 here, each defining one type with its `create_` function.
- The stub declares the three types empty, since a type the tests use but the stub lacks would be a compile error that fails every test (see **Open questions** in the roadmap).
  So the tests cannot read components, whose names the student chooses: they go only through the student's procedures.
  Each of tasks 1 to 3 therefore adds a function that reads the new type: `describe_coach`, `win_percentage` and `describe_team`.
- Each `create_` placeholder uses the empty structure constructor, such as `coach()`, which stops compiling once the type has components.
  The instructions and hints say to define each type in its own task, together with its procedures, so that the exercise stays accretive.
- Argument names avoid the names of the types, since an argument named `team` cannot be declared as `type(team)`: it is a compile error.
  Hence `head_coach`, `season` and `club`.
- F#'s `replaceCoach` returns a new record; here `replace_coach` is a subroutine that changes its `intent(inout)` argument, which is the usual way in Fortran.
- F#'s `isSameTeam` uses the record's built-in equality; Fortran has none, so `is_same_team` compares every component, and has a test for each.
  The stub returns `.false.`, so the five tests that expect `.false.` pass on the stub; the three that expect `.true.` fail.
  The last of those checks `replace_coach` from task 4: only `is_same_team` can show that the name and the stats did not change.
  The same is true of the two `.false.` tests of task 6.
- The descriptions of teams are too long for a failure message, which is cut to 80 characters, so their tests compare only an excerpt of each string, made by `test_excerpt` in the test program: 22 characters around the first difference.
  `party-robot` has the same helper.
- Two tests check the lengths of descriptions, since `assert_equal` ignores blanks at the end of a string.
