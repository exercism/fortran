# Hints

## General

- Fortran has no bitwise operators: each task needs one or two of the intrinsic functions in the introduction.
- `int(b'...')` writes an integer in binary, which makes it easier to work out the expected bits by hand.

## 1. Shift back the bits

- One function moves bits to the right and fills the left with `0` bits.
- Dividing by a power of 2 gives the same result only for values that are not negative.

## 2. Set some bits

- A bit of the result is `1` if it is `1` in the value, in the mask, or in both.

## 3. Flip specific bits

- A bit of the result is `1` if it is `1` in exactly one of the value and the mask.

## 4. Clear specific bits

- Keeping only some bits is easy with one function; the trick is to build a mask with `1` bits where the bits should be kept.
- One function turns every `1` bit of the mask into `0`, and every `0` into `1`.

## 5. Check a single bit

- One function tests the bit at a position, and returns a `logical`, from the [Booleans concept][concept-booleans].

## 6. Count the set bits

- One function counts the `1` bits of an integer.

[concept-booleans]: https://exercism.org/tracks/fortran/concepts/booleans
