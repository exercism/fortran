# Instructions

A dot matrix is an image made up of *dots* on a blank background.
It can be stored as a matrix of integers, with `0` for the background and any other number for a dot.

You are going to make some stickers of the Exercism logo, which is a dot matrix of 11 rows and 18 columns.

The file `exercism_matrix.f90` already declares all five functions, and the shape of each result, but each one returns a matrix filled with `-1`.
Replace each placeholder with your own code.

## 1. Define the Exercism logo matrix

Complete the `exercism_logo` function, which takes no arguments, and returns the logo as an `integer` matrix of 11 rows and 18 columns.
These are its rows, from the top, with `1` for a dot:

```text
  0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0,
  0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0,
  0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0,
  0, 1, 0, 0, 1, 0, 1, 0, 0, 0, 0, 1, 0, 1, 0, 0, 1, 0,
  0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0,
  1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1,
  0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0,
  0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0,
  0, 1, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0,
  0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0,
  0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0
```

```fortran
shape(exercism_logo())   ! => [11, 18]
```

Drawn with `X` for each dot, the logo looks like this:

```text
  XX          XX
 X              X
 X   X      X   X
 X  X X    X X  X
 X              X
X                X
 X    X    X    X
 X     X  X     X
 X      XX      X
 X              X
  XX          XX
```

## 2. Make the logo frown

Complete the `frown` function, which takes the `logo`, an `integer` matrix.
It returns a new matrix, the same as the logo, except that the mouth, rows 7 to 9, is turned upside down: row 7 swaps with row 9, and row 8 stays where it is.
Frowning twice gives the smiling logo again:

```fortran
frown(frown(logo))   ! => the same matrix as logo
```

The frowning logo looks like this:

```text
  XX          XX
 X              X
 X   X      X   X
 X  X X    X X  X
 X              X
X                X
 X      XX      X
 X     X  X     X
 X    X    X    X
 X              X
  XX          XX
```

## 3. Put together a sticker wall

Complete the `stickerwall` function, which takes the `logo`.
It returns a matrix of 23 rows and 36 columns, made of four stickers and a line of dots:

- at the top, the logo on the left, and the frowning logo on the right;
- then a row in which every element is `1`;
- at the bottom, the frowning logo on the left, and the logo on the right.

```fortran
shape(stickerwall(logo))   ! => [23, 36]
```

```text
  XX          XX    XX          XX
 X              X  X              X
 X   X      X   X  X   X      X   X
 X  X X    X X  X  X  X X    X X  X
 X              X  X              X
X                XX                X
 X    X    X    X  X      XX      X
 X     X  X     X  X     X  X     X
 X      XX      X  X    X    X    X
 X              X  X              X
  XX          XX    XX          XX
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
  XX          XX    XX          XX
 X              X  X              X
 X   X      X   X  X   X      X   X
 X  X X    X X  X  X  X X    X X  X
 X              X  X              X
X                XX                X
 X      XX      X  X    X    X    X
 X     X  X     X  X     X  X     X
 X    X    X    X  X      XX      X
 X              X  X              X
  XX          XX    XX          XX
```

## 4. Change dots to column pixel counts

A dot does not have to be `1`: its number can carry other information.
Complete the `column_pixel_count` function, which takes a matrix, `dots`, in which every dot is `1`.
It returns a matrix of the same shape, in which each dot is replaced by the number of dots in its column, and the background stays `0`.

```fortran
column_pixel_count(reshape([1, 0, 0, &
                            1, 1, 0, &
                            1, 1, 1], [3, 3], order=[2, 1]))
! => 3  0  0
!    3  2  0
!    3  2  1
```

## 5. Lay the logo on its side

Complete the `lie_down` function, which takes the `logo`.
It returns a new matrix whose rows are the columns of the logo, so that a logo of 11 rows and 18 columns becomes a matrix of 18 rows and 11 columns.

```fortran
lie_down(reshape([1, 0, 1, &
                  0, 1, 1], [2, 3], order=[2, 1]))
! => 1  0
!    0  1
!    1  1
```
