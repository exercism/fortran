# Hints

## General

- `random_number` is a subroutine: run it with `call`, passing the variable to store the random number in.
- Its result is from 0 up to, but not including, 1: scale and shift it to the range you need.
- For a random integer, scale the number by how many integers there are in the range, then round down.
- Check both ends of every range: it is easy to make a range one too short.

## 1. Generate a random planet

- Store the classes in a string, and choose a random position in it.
- A substring of length 1, as in the [Strings concept][concept-strings], gives the character at that position.

## 2. Generate a random starship registry number

- There are 9000 numbers from 1000 to 9999.
- A `write` statement, as in the [String Formatting concept][concept-string-formatting], can put the prefix and the number together.

## 3. Generate a random stardate

- `random_number` can store its result straight into a `double precision` variable.

## 4. Generate a rounded stardate

- Rounding a stardate from task 3 would make 41000.0 and 42000.0 half as likely as the others.
- Instead, count how many tenths there are from 41000.0 to 42000.0, both included, choose a random integer number of tenths, and divide.

## 5. Generate several stardates

- `random_number` can fill a whole array in one call, when it is passed the array.
- Arithmetic works on a whole array at once, as in the [Array Operations concept][concept-array-operations], so one statement can scale and shift every element.

## 6. Pick some random starships from a list

- `starships` has `intent(in)`, so copy it into a local array before changing anything.
- Shuffle the copy with the Fisher–Yates shuffle, then return the first `number_needed` elements.
- An array section, as in the [Arrays concept][concept-arrays], gives the first elements of an array.

[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
[concept-string-formatting]: https://exercism.org/tracks/fortran/concepts/string-formatting
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
