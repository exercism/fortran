# Introduction

## Bitwise Operations

Every `integer` is stored as a row of *bits*, binary digits that are each `0` or `1`.
A default `integer` has 32 of them.
*Bitwise operations* work on those bits directly, instead of on the number as a whole.

Fortran has no bitwise operators, such as the `&`, `|` and `^` of C, Java and Python.
Instead, it has intrinsic functions, which work on integers.

### Bits and their positions

The bits are numbered from the right, starting at `0`.
In the number 6, which is `110` in binary, bit 0 is `0`, and bits 1 and 2 are `1`.

Bit positions start at `0` because bit `n` stands for the value `2**n`: 6 is `2**2 + 2**1`.

### Writing numbers in binary

A number can be written in binary with a *BOZ literal*, such as `b'110'`, the letter `b` followed by the binary digits in quotes.
The name comes from binary, octal and hexadecimal, the three bases it allows: `o'12'` is octal, and `z'A'` hexadecimal.
In Fortran 2008, a BOZ literal has no type of its own, so convert it to an integer with `int` before using it:

```fortran
int(b'110')    ! => 6
int(b'1001')   ! => 9
```

### Combining bits: `iand`, `ior`, `ieor` and `not`

The first three functions combine the bits in the same position of two integers, one position at a time.
`not` works on a single integer:

| Function     | A bit of the result is `1` when                | In C, Java and Python |
| ------------ | ---------------------------------------------- | --------------------- |
| `iand(i, j)` | both bits are `1`                              | `i & j`               |
| `ior(i, j)`  | at least one of the bits is `1`                | `i \| j`              |
| `ieor(i, j)` | exactly one of the bits is `1`                 | `i ^ j`               |
| `not(i)`     | the bit of `i` is `0` (every bit is flipped)   | `~i`                  |

```fortran
iand(int(b'1100'), int(b'1010'))   ! => 8, which is 1000 in binary
ior(int(b'1100'), int(b'1010'))    ! => 14, which is 1110 in binary
ieor(int(b'1100'), int(b'1010'))   ! => 6, which is 0110 in binary
```

A common use is a *mask*: an integer whose `1` bits pick out the positions to work on.
`ior(value, mask)` sets those bits to `1`, `ieor(value, mask)` flips them, and `iand(value, mask)` keeps only those bits, setting every other bit to `0`.

`not` flips all 32 bits, including those to the left of the bits that matter, so `not(0)` is `-1`, whose bits are all `1`.
That is why the examples above leave `not` out; it is most useful combined with `iand`, to keep every bit except those of a mask.

### Shifting bits: `shiftl` and `shiftr`

`shiftl(i, n)` moves every bit of `i` left by `n` positions, and `shiftr(i, n)` moves them right.
Bits that move past either end are lost, and the positions left empty are filled with `0`:

```fortran
shiftl(int(b'1001'), 2)   ! => 36, which is 100100 in binary
shiftr(int(b'1001'), 2)   ! => 2, which is 10 in binary
```

Each shift left by one position doubles a small positive number, and each shift right halves it, dropping any remainder.

### Single bits: `btest`, `ibset` and `ibclr`

These functions work on the bit at one position, `pos`:

```fortran
btest(int(b'110'), 1)   ! => .true., since bit 1 is 1
btest(int(b'110'), 0)   ! => .false., since bit 0 is 0
ibset(int(b'110'), 0)   ! => 7, which is 111: bit 0 is set to 1
ibclr(int(b'110'), 2)   ! => 2, which is 010: bit 2 is cleared to 0
```

`btest` returns a `logical`, from the [Booleans concept][concept-booleans]; the others return a new integer.

### Counting bits: `popcnt`

`popcnt(i)` counts the bits of `i` that are `1`:

```fortran
popcnt(int(b'1011'))   ! => 3
popcnt(0)              ! => 0
```

[concept-booleans]: https://exercism.org/tracks/fortran/concepts/booleans
