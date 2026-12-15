# Hints

## General

- Use `=>` to change what a pointer refers to, and `=` to change the value of its target.
- The `associated` function tells whether a pointer refers to something.

## 1. Create a vote counter

- A counter needs a target of its own, which no other variable shares: the `allocate` statement creates one.
- Once the result refers to a target, an ordinary assignment sets the target's value.

## 2. Get the number of votes from a counter

- A pointer that refers to nothing cannot be read, so check it with `associated` before using its value, as in an `if` block from the [Conditionals concept][concept-conditionals].

## 3. Increment the votes of a counter

- The counter is an `intent(in)` pointer: the subroutine cannot change what it refers to, but it can change the value of its target.

## 4. Create an election result

- The result needs a new target, as in task 1.
- `%` reaches the components through the pointer, as for any value of a derived type from the [Derived Types concept][concept-derived-types].

## 5. Announce the results

- A `write` statement into a `character` variable turns a number into text, as in the [String Formatting concept][concept-string-formatting].
- The `i0` edit descriptor writes an integer with no extra blanks.
- The `character` variable must be long enough for the text, or the program stops with an error.
  A name can have any length, so write only the number to the variable, and join the parts with `//`.
- `trim` removes the blanks left at the end of the variable, as in the [Strings concept][concept-strings].

## 6. Swap the counters

- The counters are `intent(inout)` pointers, so the subroutine can change what they refer to, and the caller's pointers follow.
- Using `=` would copy votes between the targets: use `=>` instead.
- A swap needs somewhere to keep the first association while the first pointer is changed: a local pointer works.

[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[concept-derived-types]: https://exercism.org/tracks/fortran/concepts/derived-types
[concept-string-formatting]: https://exercism.org/tracks/fortran/concepts/string-formatting
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
