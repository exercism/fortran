# Instructions

In this exercise you will simulate the first turn of a game of [Blackjack][wiki-blackjack].

You receive two cards, and can see the dealer's card that is face up.
Each card is given as a lowercase string, such as `"ace"`, `"king"` or `"three"`.
The value of each card is:

| Card    | Value | Card      | Value |
| ------- | ----- | --------- | ----- |
| `ace`   | 11    | `eight`   | 8     |
| `two`   | 2     | `nine`    | 9     |
| `three` | 3     | `ten`     | 10    |
| `four`  | 4     | `jack`    | 10    |
| `five`  | 5     | `queen`   | 10    |
| `six`   | 6     | `king`    | 10    |
| `seven` | 7     | any other | 0     |

Usually an ace can count as 1 or 11, but to keep things simple, here it always counts as 11.

Depending on your two cards and the dealer's card, you choose one of these moves for the first turn:

- Stand (`S`)
- Hit (`H`)
- Split (`P`)
- Automatically win (`W`)

You will follow the strategy that your friend Alex has been working on, which is not yet perfect:

- If you have a pair of aces, always split them.
- If you have a Blackjack, two cards that add up to 21, and the dealer does not have an ace, a picture card (jack, queen or king) or a ten, you win automatically.
  If the dealer does have one of those cards, stand and wait for the dealer's other card.
- If your cards add up to between 17 and 20, always stand.
- If your cards add up to between 12 and 16, stand, unless the dealer's card is worth 7 or more: then hit.
- If your cards add up to 11 or less, always hit.

The file `blackjack.f90` already declares both functions, but `parse_card` returns `-1`, and `first_turn` returns `"?"`.
Replace each placeholder with your own code.

## 1. Calculate the value of a card

Complete the `parse_card` function, which takes one argument, `card`, as a `character(len=*)`.
It returns the value of the card, as an `integer`.

```fortran
parse_card("ace")
! => 11
```

## 2. Decide on the first turn

Complete the `first_turn` function, which takes three arguments, each a `character(len=*)`:

1. `card1`: your first card;
2. `card2`: your second card;
3. `dealer_card`: the dealer's card that is face up.

It returns your move as a single `character`: `"S"`, `"H"`, `"P"` or `"W"`.

```fortran
first_turn("ace", "ace", "jack")
! => "P"

first_turn("ace", "king", "ace")
! => "S"

first_turn("five", "queen", "ace")
! => "H"
```

[wiki-blackjack]: https://en.wikipedia.org/wiki/Blackjack
