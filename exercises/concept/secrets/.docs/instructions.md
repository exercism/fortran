# Instructions

Your friend has just sent you a message with an important secret.
Not wanting to make it easy for others to read it, they encrypted the message with a series of bit manipulations.
You will need to write the functions that help decrypt it.

Every function takes and returns default `integer` values.
The examples write them as binary BOZ literals, such as `int(b'1001')`, so that the bits are easy to see.

The file `secrets.f90` already declares all six functions, but each one returns `-1` or `.false.`.

## 1. Shift back the bits

The first step in decrypting the message is to undo the shift of the encryption, by shifting the bits back to the right.
The later steps assume that `0` bits come in from the left, even for a negative value.

Complete the `shift_back` function, which takes two `integer` arguments, `value` and `amount`, and returns `value` with its bits shifted right by `amount` positions.

```fortran
shift_back(int(b'1001'), 2)
! => 2, which is 0010 in binary
```

## 2. Set some bits

Next, some bits need to be set to `1`.

Complete the `set_bits` function, which takes two `integer` arguments, `value` and `mask`, and returns `value` with a bit set to `1` wherever the same bit of `mask` is `1`.
All other bits stay unchanged.

```fortran
set_bits(int(b'0110'), int(b'0101'))
! => 7, which is 0111 in binary
```

## 3. Flip specific bits

Some bits were flipped during encryption, and need to be flipped back.

Complete the `flip_bits` function, which takes two `integer` arguments, `value` and `mask`, and returns `value` with a bit flipped wherever the same bit of `mask` is `1`.
All other bits stay unchanged.

```fortran
flip_bits(int(b'1100'), int(b'0101'))
! => 9, which is 1001 in binary
```

## 4. Clear specific bits

Some bits always decrypt to `0`.

Complete the `clear_bits` function, which takes two `integer` arguments, `value` and `mask`, and returns `value` with a bit set to `0` wherever the same bit of `mask` is `1`.
All other bits stay unchanged.

```fortran
clear_bits(int(b'0110'), int(b'0101'))
! => 2, which is 0010 in binary
```

## 5. Check a single bit

Each decrypted number carries a marker in one of its bits.

Complete the `is_bit_set` function, which takes two `integer` arguments, `value` and `position`, and returns `.true.` if the bit of `value` at `position` is `1`, or `.false.` if it is `0`.
Positions count from `0`, for the rightmost bit.

```fortran
is_bit_set(int(b'0110'), 1)
! => .true.
is_bit_set(int(b'0110'), 0)
! => .false.
```

## 6. Count the set bits

Finally, your friend added a checksum to the message: the number of bits that are `1` in each decrypted number.

Complete the `count_set_bits` function, which takes an `integer`, `value`, and returns the number of its bits that are `1`, an `integer`.

```fortran
count_set_bits(int(b'1011'))
! => 3
```
