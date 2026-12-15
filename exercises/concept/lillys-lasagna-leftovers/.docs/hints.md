# Hints

## General

- `present` tells you whether the caller gave an optional argument.
- A local variable can hold either the caller's value or the default, so that the rest of the procedure does not need to check `present` again.
- Do not give that local variable its default in its declaration: set it with an assignment.
- The Fortran-lang tutorial has a section on [optional arguments][ref-fortran-optional].

## 1. Allow changing the preparation time

- Decide how many minutes each layer takes, then multiply.

## 2. Allow changing the time in the oven

- An absent `cooking_style` is the same as `"normal"`.
- Never compare an absent argument with a string.
  Fortran does not promise to skip the second half of `.or.` or `.and.`, so check `present` in an `if` of its own.
- A local variable declared as `character(len=:), allocatable`, from the [Strings concept][concept-strings], can hold either the caller's style or `"normal"`.
- Then a `select case` on that variable, from the [Select Case concept][concept-select-case], can choose the time.

## 3. Split the leftovers

- The tests call `split_leftovers` with keyword arguments in different orders.
  Your function does not need to do anything special for that: Fortran matches the keywords to the arguments.
- Each optional argument needs its own default.

## 4. Share the leftovers

- Integer division and `mod`, from the [Numbers concept][concept-numbers], give the two results.
- `portion` is always given, but `remainder` may be absent.

[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[concept-select-case]: https://exercism.org/tracks/fortran/concepts/select-case
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
[ref-fortran-optional]: https://fortran-lang.org/learn/quickstart/organising_code/#optional-arguments
