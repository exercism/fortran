# Instructions

Mary is a big fan of the TV series *Star Trek: The Next Generation*.
She often plays pen-and-paper role-playing games, where she and her friends pretend to be the crew of the *Starship Enterprise*.
Mary's character is Captain Picard, which means she has to keep the captain's log.
She loves the creative part of the game, but does not like to make up random data on the spot.

Help Mary by writing functions that generate random data for the captain's log.
None of the functions takes a seed, and each call should give a new random result.

The file `captains_log.f90` already declares all six functions, but each one returns a blank, `-1.0d0`, or an array filled with one of them.

## 1. Generate a random planet

The *Starship Enterprise* encounters many planets in its travels.
Planets in the Star Trek universe are split into classes by their properties: Earth, for example, is a class M planet.
The classes are D, H, J, K, L, M, N, R, T and Y.

Complete the `random_planet` function, which takes no arguments, and returns one of the planetary classes at random, as a `character(len=1)`.
Every class should be equally likely.

```fortran
random_planet()
! => "K", for example
```

## 2. Generate a random starship registry number

The *Enterprise*, registry number NCC-1701, is not the only starship flying around!
When it meets another starship, Mary needs to log that starship's registry number.

A registry number is the prefix `"NCC-"`, followed by a number from 1000 to 9999, both included.

Complete the `random_ship_registry_number` function, which takes no arguments, and returns a random registry number, as a `character(len=8)`.
Every number from 1000 to 9999 should be equally likely.

```fortran
random_ship_registry_number()
! => "NCC-1947", for example
```

## 3. Generate a random stardate

What use is a log without dates?

A stardate is a floating-point number.
The adventures of the *Starship Enterprise* in the first season of *The Next Generation* take place between stardates 41000.0 and 42000.0.
The "4" stands for the 24th century, and the "1" for the first season.

Complete the `random_stardate` function, which takes no arguments, and returns a random `double precision` stardate, from 41000.0 up to, but not including, 42000.0.

```fortran
random_stardate()
! => 41458.157213109340d0, for example
```

## 4. Generate a rounded stardate

The crew complain that stardates have too many decimal places, so Mary decides to use only one.

Complete the `random_stardate_v2` function, which takes no arguments, and returns a random `double precision` stardate with one decimal place, from 41000.0 to 42000.0, both included.
Every one of these stardates should be equally likely.

```fortran
random_stardate_v2()
! => 41732.6d0, for example
```

## 5. Generate several stardates

Mary likes to prepare for a game by making a list of stardates in advance.

Complete the `random_stardates` function, which takes an `integer`, `n`, and returns an array of `n` random `double precision` stardates, each from 41000.0 up to, but not including, 42000.0, as in task 3.
`n` may be 0.

```fortran
random_stardates(3)
! => [41402.20968402834d0, 41917.0386291742d0, 41052.88516104245d0], for example
```

## 6. Pick some random starships from a list

In one version of the game, the *Enterprise* meets other starships, and Mary needs a selection of them.
She has a list of possible starships, but needs only a few of them in each game, chosen at random.

Complete the `pick_starships` function, which takes an array of registry numbers, `starships`, each a `character(len=8)`, and an `integer`, `number_needed`.
It returns an array of `number_needed` registry numbers, chosen at random from `starships`, with no starship chosen twice.
The registry numbers in `starships` are all different, and `number_needed` is from 0 to the size of `starships`.

```fortran
pick_starships(["NCC-5011", "NCC-1228", "NCC-7039", "NCC-3978", "NCC-1476"], 2)
! => ["NCC-1228", "NCC-5011"], for example
```
