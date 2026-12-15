# Design

## Goal

Teach the `optional-arguments` concept: checking optional arguments with `present`, giving them default values, setting an optional result only when the caller wants it, and calling procedures with keyword arguments.

## Learning objectives

- Check whether an optional argument was given with `present`, and never use it when it is absent.
- Give an optional argument a default value through a local variable, set by assignment rather than in its declaration.
- Handle an optional string argument, without comparing it when it is absent.
- Handle two independent optional arguments, each with its own default.
- Set an optional `intent(out)` argument only when it is present.
- Read calls with keyword arguments, in any order and mixed with positional arguments.

## Out of scope

- Writing the `optional` attribute: the stub declares every argument, so that the tests compile.
- Writing calls with keyword arguments: the tests make the calls, and the instructions show them.
- Passing an absent argument on to another procedure, and explicit interfaces, which are in `about.md` only.
- `select case`, from the `select-case` concept, which is up the prerequisite chain but not needed: the exemplar for task 2 uses an `if` chain.

## Concepts

- `optional-arguments`: `optional`, `present`, default values, and keyword arguments.

## Prerequisites

- `subroutines`: `intent(out)` arguments, for task 4; and through it `select-case`, `strings`, `arrays`, `loops`, `conditionals`, `numbers`, `booleans` and `basics`.

## Notes for maintainers

- Adapted from `common-lisp/lillys-lasagna-leftovers`.
  - Common Lisp's task 1 uses rest arguments, which Fortran lacks: here task 1 gives `preparation_time` an optional `minutes_per_layer`, with a default of 19, Common Lisp's time per layer.
  - Common Lisp's tasks 2 and 3 distinguish an absent argument from `nil`, which Fortran cannot do: they are merged into task 2, and the styles are strings rather than keywords.
  - Common Lisp's tasks 4 and 5 are merged into task 3, since the stub must declare `human` and `alien` optional from the start for task 5's tests to compile.
  - Common Lisp's task 6 returns a keyword or a number, which Fortran cannot do, so it is dropped.
  - Task 4, `share_leftovers`, is new, so that the exercise practises an optional `intent(out)` argument.
- A solution that uses an absent argument usually crashes with a segmentation fault, which ends the test run before any results are reported.
  The instructions warn about this, and the hints repeat it for the string comparison in task 2, where `.not. present(s) .or. s == "normal"` is the tempting mistake: Fortran does not short-circuit.
- The tests set `test_remainder` to `-1` before each call, so that a stub or solution that never sets it fails deterministically.
- The stub sets only `portion`; GFortran warns that `remainder` is never set, like the unused-argument warnings of the other placeholders.
- Every task's tests call the procedure both with and without its optional arguments, and with keywords in different orders.
