# Design

## Goal

Teach the `errors` concept: reporting failures through a status argument with named error codes, turning a status into a message, and combining the statuses of several checks, since Fortran has no exceptions.

## Learning objectives

- Report the result of a check through an `integer, intent(out)` status argument, set on every path.
- Use named constants for status codes instead of bare numbers.
- Turn a status into a message, with a fallback for unknown codes.
- Call procedures that report a status, check each status, and combine them into an overall status and message.

## Out of scope

- `error stop`, which ends the test run, so the tests cannot check it: it is in the introduction and `about.md` only.
- `stat=`, `errmsg=`, `iostat=` and `iomsg=`, which report errors from statements of the `allocatable-arrays` and `string-formatting` concepts: no task needs them, and they are in `about.md` only.
- Optional status arguments, which need the `optional-arguments` concept.
- Declaring the named constants: the stub declares them, since the tests use them.
- Numbers in the messages, with `write` from the `string-formatting` concept: every message is a fixed string.
- `select case`, from the `select-case` concept, which is up the prerequisite chain but not needed: the exemplar for task 3 uses an `if` chain.

## Concepts

- `errors`: status arguments, named error codes, messages, and `error stop`.

## Prerequisites

- `string-formatting`, and through it `subroutines`, for `intent(out)` arguments, `strings`, for the messages, and `conditionals`.
  No task needs formatting; `string-formatting` is a prerequisite only because of the order of the syllabus.

## Notes for maintainers

- Adapted from `julia/factory-sensors`, which throws exceptions and writes log messages.
  - Julia's `ErrorException`, `ArgumentError` and `DomainError` become the status codes `humidity_too_high`, `sensor_broken` and `overheating`, and Julia's `MachineError` becomes `machine_failure`.
  - Julia represents a broken sensor by `nothing`, which Fortran lacks; here a broken sensor reports a temperature below absolute zero.
  - Julia's log messages include the measurements; here the messages are fixed strings, which keeps the exercise on status arguments.
  - Julia's task 3, defining an exception type, has no Fortran equivalent; task 3 here is `status_message`.
- Task 4 joins the messages of failed checks with `"; "`, so that one status and one message report both checks, as Julia's single `MachineError` follows both logs.
- The stub declares the five named constants, since the tests refer to them; a missing constant would be a compile error that fails every test.
- The tests check the length of two messages, since `assert_equal` ignores blanks at the end of a string.
- The stub's placeholders are a status of `-1` and a message of `"#"`, which no test expects, so every test fails on the stub.
