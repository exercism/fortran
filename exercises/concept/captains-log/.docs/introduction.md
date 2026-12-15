# Introduction

## Randomness

Many programs need random values: to roll dice in a game, to shuffle a deck of cards, or to simulate events in the real world.
A computer makes them with a *pseudorandom number generator*, an algorithm that produces numbers that look random, though each one is calculated from the last.
They are good enough for games and simulations, but not for cryptography, such as making passwords.

### `random_number`

Fortran has one built-in generator, `random_number`.
It is a subroutine, from the [Subroutines concept][concept-subroutines], which stores its result in the variable passed to it.

```fortran
double precision :: x

call random_number(x)   ! x => 0.78313925682867491, for example
```

The result is a number from 0 up to, but not including, 1, with every value in that range equally likely.

Passed an array, `random_number` fills every element with a different random number:

```fortran
double precision :: xs(3)

call random_number(xs)   ! xs => [0.2698..., 0.9463..., 0.0123...], for example
```

### Other ranges

To get a random number in another range, scale it and shift it.
If `x` is from `0` up to `1`, then `low + (high - low) * x` is from `low` up to `high`:

```fortran
call random_number(x)
temperature = 15.0d0 + 10.0d0 * x   ! from 15.0d0 up to 25.0d0
```

For a random integer, scale the number to a range of the right width, then round it down with `floor`, from the [Numbers concept][concept-numbers].
For a roll of a die, from 1 to 6:

```fortran
call random_number(x)
roll = 1 + floor(6 * x)   ! 6 * x is from 0 up to 6, so floor gives 0 to 5
```

Each of the integers is equally likely.
Check both ends of the range: an off-by-one mistake here gives a range that is one too short, or one too long.

### Random choices

A random index chooses a random element of an array, or a random character of a string:

```fortran
integer :: primes(5)
character(len=4), parameter :: suits = "CDHS"

primes = [2, 3, 5, 7, 11]
call random_number(x)
i = 1 + floor(size(primes) * x)
primes(i)        ! 2, 3, 5, 7 or 11

call random_number(x)
i = 1 + floor(len(suits) * x)
suits(i:i)       ! "C", "D", "H" or "S"
```

Each choice is independent, so the same element can come up more than once.
To choose several elements without repeating any, *shuffle* a copy of the array, putting it in a random order, then take as many elements as you need from the start.

The usual way to shuffle is the *Fisher–Yates shuffle*.
For each position `i`, from the last position down to the second:

1. choose a random position `j` from 1 to `i`, both included;
2. swap the elements at positions `i` and `j`.

Swapping two elements needs a third variable to hold one of them while the other is copied.

### Seeding

The generator starts from a *seed*, a few numbers from which it calculates the whole sequence.
`call random_seed()` sets a new seed, chosen by the compiler.

When a program starts, recent versions of GFortran choose an unpredictable seed, so each run gives different numbers.
Some other compilers start from the same seed every time, so each run gives the same numbers unless the program calls `random_seed` first.

[concept-numbers]: https://exercism.org/tracks/fortran/concepts/numbers
[concept-subroutines]: https://exercism.org/tracks/fortran/concepts/subroutines
