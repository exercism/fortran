# Hints

## General

- The Wikibooks page on [Fortran control][web-wikibooks-select-case] has a section on `select case`.

## 1. Calculate the value of a card

- A `select case` on `card` can have one `case` for each card name.
- Several names with the same value can share one `case`, in a list separated by commas.
- `case default` catches every card that is not in the table.

## 2. Decide on the first turn

- Use `parse_card` from task 1 to work out the value of your hand, and of the dealer's card.
- A `select case` on the value of your hand can use ranges, such as `(17:20)`, for the strategy's bands.
- Some bands also depend on the dealer's card: an `if` construct, from the [Conditionals concept][concept-conditionals], can go inside a `case`.
- A pair of aces is the only hand worth 22.

[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[web-wikibooks-select-case]: https://en.wikibooks.org/wiki/Fortran/Fortran_control#case_(switch)
