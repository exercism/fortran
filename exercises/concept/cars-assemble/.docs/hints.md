# Hints

## General

- The Fortran-lang website has a section on [operators and flow control][ref-fortran-control-flow], including the `if` construct.
- Each function can call the functions you have already written, as in the [Basics concept][concept-basics].

## 1. Calculate the success rate

- An `if` construct with several `else if` blocks can choose among the speed bands.
- The conditions are tested from top to bottom, so a later condition can rely on the earlier ones being false.
- Make sure that every speed from `0` to `10` sets the result.

## 2. Calculate the production rate per hour

- The production at speed `1` is a constant: a `parameter`, from the [Basics concept][concept-basics], gives it a name.
- First work out how many cars the line produces in total, including the faulty ones, then multiply by the success rate from task 1.
- Multiplying an `integer` by a `double precision` gives a `double precision`, as in the [Numbers concept][concept-numbers].

## 3. Calculate the number of working cars produced per minute

- There are 60 minutes in an hour.
- One of the conversion functions from the [Numbers concept][concept-numbers] rounds a `double precision` down to an `integer`.

[concept-basics]: https://exercism.org/tracks/fortran/concepts/basics
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[ref-fortran-control-flow]: https://fortran-lang.org/learn/quickstart/operators_control_flow/#conditional-construct-if
