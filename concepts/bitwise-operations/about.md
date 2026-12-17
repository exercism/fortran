# About

Every `integer` is stored as a row of *bits*, binary digits that are each `0` or `1`.
*Bitwise operations* read and change those bits directly, instead of treating the integer as a number.

They are used for compact sets of yes-or-no flags, for hardware registers and file formats, for checksums, hashes and random number generators, and for some fast arithmetic tricks.

C, Java, Python and many other languages have bitwise operators, such as `&`, `|`, `^`, `~`, `<<` and `>>`.
Fortran has none: it has a family of intrinsic functions instead, about half of them standard since Fortran 90, and the rest added in Fortran 2008.

## Bits, positions and sizes

A default `integer` has 32 bits; `bit_size(0)` returns that number.
The bits are numbered from the right, from `0` to `31`, and bit `n` stands for the value `2**n`:

```fortran
! 6 is 110 in binary: 2**2 + 2**1
btest(6, 0)   ! => .false.
btest(6, 1)   ! => .true.
btest(6, 2)   ! => .true.
```

Integers of other kinds, from the [Kinds concept][concept-kinds], have other sizes: an `int64` has 64 bits.

## Negative numbers

Every common compiler stores a negative integer in *two's complement*: `-n` is stored as `not(n - 1)`, so its leftmost bit is `1`.
So `-1` has all 32 bits set, and `huge(0)`, the largest default integer, 2147483647, is every bit except the leftmost.

```fortran
not(0)          ! => -1
popcnt(-1)      ! => 32
```

The standard describes the bit functions with a model that does not depend on how the hardware stores numbers.
All current machines use two's complement, and on them the results are the ones shown here.
Bit manipulation is easiest to reason about with values that are not negative.

## Writing numbers in binary, octal and hexadecimal

A *BOZ literal* writes a number in base 2, 8 or 16: `b'1010'`, `o'12'` and `z'A'` all mean 10.
The letter can be upper or lower case, and the quotes single or double.

In Fortran 2008, a BOZ literal has no type of its own, so it may appear only:

- in `int`, `real`, `dble` or `cmplx`, which convert it, as in `int(b'1010')`;
- as an argument of a few bit functions, such as `iand`, `ior`, `ieor`, `merge_bits`, `dshiftl` and `dshiftr`, but not as both of the values to combine: `iand(n, b'1')` works, and `iand(b'1', b'1')` is an error;
- in a `data` statement, an older way to give variables starting values, which this syllabus does not cover.

Elsewhere, such as in `x = b'1010'`, GFortran reports an error with `-std=f2008`.
So write `int(b'1010')`, or give the value a name, as in `integer, parameter :: mask = int(b'1010')`.

To print an integer in binary, octal or hexadecimal, use the `b`, `o` or `z` edit descriptor, from the [String Formatting concept][concept-string-formatting]:

```fortran
write(text, '(b0)') 9     ! text => "1001"
write(text, '(b8.8)') 9   ! text => "00001001"
write(text, '(z0)') 255   ! text => "FF"
```

## Combining bits

| Function     | A bit of the result is `1` when              | C, Java, Python |
| ------------ | -------------------------------------------- | --------------- |
| `iand(i, j)` | both bits are `1`                            | `i & j`         |
| `ior(i, j)`  | at least one bit is `1`                      | `i \| j`        |
| `ieor(i, j)` | exactly one bit is `1`                       | `i ^ j`         |
| `not(i)`     | the bit of `i` is `0`                        | `~i`            |

```fortran
iand(int(b'1100'), int(b'1010'))   ! => 8, which is 1000
ior(int(b'1100'), int(b'1010'))    ! => 14, which is 1110
ieor(int(b'1100'), int(b'1010'))   ! => 6, which is 0110
```

Both arguments must have the same kind.

`merge_bits(i, j, mask)`, from Fortran 2008, takes each bit from `i` where `mask` has a `1`, and from `j` where it has a `0`:

```fortran
merge_bits(int(b'1100'), int(b'0011'), int(b'1010'))   ! => 9, which is 1001
```

Fortran's logical operators, such as `.and.`, work only on `logical` values: `6 .and. 5` is a compile error.
GFortran also has the functions `and`, `or` and `xor` as extensions, but they are not standard Fortran, and `-std=f2008` rejects them.

## Masks and flags

A *mask* is an integer whose `1` bits pick out the positions to work on:

- `ior(value, mask)` sets the bits of the mask to `1`;
- `ieor(value, mask)` flips them;
- `iand(value, not(mask))` clears them to `0`;
- `iand(value, mask)` keeps only them, and clears every other bit.

A set of flags packs many yes-or-no values into one integer, each with its own bit:

```fortran
integer, parameter :: can_read = 1, can_write = 2, can_run = 4

flags = ior(can_read, can_write)
btest(flags, 1)                  ! => .true., since can_write is bit 1
iand(flags, can_run) /= 0        ! => .false.
iand(flags, not(can_write))      ! => 1, with can_write cleared
```

## Shifting

| Function         | Moves the bits of `i`                                                       |
| ---------------- | --------------------------------------------------------------------------- |
| `shiftl(i, n)`   | left by `n` positions, filling with `0` (C's `<<`)                          |
| `shiftr(i, n)`   | right by `n` positions, filling with `0` (Java's `>>>`)                     |
| `shifta(i, n)`   | right by `n` positions, filling with copies of the leftmost bit (Java's `>>`) |
| `ishft(i, n)`    | left by `n` if `n` is positive, right by `-n` if negative, filling with `0` |
| `ishftc(i, n)`   | round in a circle, so that bits leaving one end come back at the other      |

`shiftl`, `shiftr` and `shifta` are from Fortran 2008; `ishft` and `ishftc` are older, and still common in existing code.

```fortran
shiftl(int(b'1001'), 2)      ! => 36, which is 100100
shiftr(int(b'1001'), 2)      ! => 2, which is 10
shifta(-16, 2)               ! => -4: the sign is kept
shiftr(-16, 2)               ! => 1073741820: the sign bit becomes an ordinary bit
ishftc(int(b'1001'), 1, 4)   ! => 3: rotates only the 4 rightmost bits
```

For values that are not negative, `shiftl(i, n)` multiplies by `2**n`, as long as no `1` bit reaches the leftmost position, which marks a negative number, or is pushed past it, and `shiftr(i, n)` divides by `2**n`, dropping the remainder.
The shift must be between `0` and `bit_size(i)`; shifting by the full size gives `0`, except that `shifta` of a negative value gives `-1`.

## Single bits and groups of bits

```fortran
btest(i, pos)               ! .true. if bit pos is 1
ibset(i, pos)               ! i with bit pos set to 1
ibclr(i, pos)               ! i with bit pos cleared to 0
ibits(i, pos, len)          ! the len bits from pos upwards, moved down to bit 0
call mvbits(from, frompos, len, to, topos)   ! copies bits into to
```

```fortran
ibset(int(b'110'), 0)          ! => 7, which is 111
ibclr(int(b'110'), 2)          ! => 2, which is 010
ibits(int(b'110110'), 1, 3)    ! => 3, which is 011
```

`maskr(n)` and `maskl(n)`, from Fortran 2008, give an integer with the rightmost or leftmost `n` bits set: `maskr(3)` is `7`.

## Counting bits

These are all from Fortran 2008:

| Function    | Returns                                                        |
| ----------- | -------------------------------------------------------------- |
| `popcnt(i)` | the number of `1` bits (the *population count*)                |
| `poppar(i)` | `1` if that number is odd, `0` if it is even (the *parity*)    |
| `leadz(i)`  | the number of `0` bits to the left of the leftmost `1`         |
| `trailz(i)` | the number of `0` bits to the right of the rightmost `1`       |

```fortran
popcnt(int(b'1011'))   ! => 3
poppar(int(b'1011'))   ! => 1
leadz(1)               ! => 31
trailz(8)              ! => 3
```

With no `1` bits at all, every bit counts: `leadz(0)` and `trailz(0)` are both `32`.

## Further reading

- [GNU Fortran: Bit manipulation intrinsics, such as IAND][ref-gfortran-iand]
- [GNU Fortran: POPCNT][ref-gfortran-popcnt]
- [GNU Fortran: SHIFTR][ref-gfortran-shiftr]
- [Wikipedia: Bitwise operation][wiki-bitwise]
- [Wikipedia: Two's complement][wiki-twos-complement]
- [Wikipedia: Mask (computing)][wiki-mask]

[concept-kinds]: https://exercism.org/tracks/fortran/concepts/kinds
[concept-string-formatting]: https://exercism.org/tracks/fortran/concepts/string-formatting
[ref-gfortran-iand]: https://gcc.gnu.org/onlinedocs/gfortran/IAND.html
[ref-gfortran-popcnt]: https://gcc.gnu.org/onlinedocs/gfortran/POPCNT.html
[ref-gfortran-shiftr]: https://gcc.gnu.org/onlinedocs/gfortran/SHIFTR.html
[wiki-bitwise]: https://en.wikipedia.org/wiki/Bitwise_operation
[wiki-mask]: https://en.wikipedia.org/wiki/Mask_(computing)
[wiki-twos-complement]: https://en.wikipedia.org/wiki/Two%27s_complement
