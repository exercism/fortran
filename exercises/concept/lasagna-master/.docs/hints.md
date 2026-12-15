# Hints

## General

- Look at the declarations in `lasagna_master.f90`: each argument's `intent` says whether you read it, set it, or change it.
- An `intent(out)` argument has no value when the subroutine starts, so give it one before you add to it.
- The [Arrays concept][concept-arrays] explains arrays of strings.
- The Fortran-lang tutorial has a section on [subroutines][ref-fortran-subroutines].

## 1. Estimate the preparation time

- `size`, from the [Arrays concept][concept-arrays], gives the number of layers.

## 2. Compute the amounts of noodles and sauce needed

- A counted `do` loop, from the [Loops concept][concept-loops], can visit each layer in turn.
- `==` compares a layer with a string, and ignores the blanks at the end of the layer, as in the [Strings concept][concept-strings].
- A `select case` on the layer, from the [Select Case concept][concept-select-case], would work too.

## 3. Add the secret ingredient

- The two lists can have different sizes: `size` gives the position of the last item of each.
- `my_list` has `intent(inout)`, so an assignment to one of its elements changes your list.

## 4. Scale the recipe

- Each amount is for two portions, so first think of the amount for one portion.
- Take care with integer division, from the [Numbers concept][concept-numbers]: `3 / 2` is `1`.

[concept-arrays]: https://exercism.org/tracks/fortran/concepts/arrays
[concept-loops]: https://exercism.org/tracks/fortran/concepts/loops
[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[concept-select-case]: https://exercism.org/tracks/fortran/concepts/select-case
[concept-strings]: https://exercism.org/tracks/fortran/concepts/strings
[ref-fortran-subroutines]: https://fortran-lang.org/learn/quickstart/organising_code/#subroutines
