# Instructions

Turndit Inc. is producing a new turntable which can skip between tracks on a record.
Nobody knows why that is a good thing, but they insist on doing it anyway.
They need help working out how to move the needle to the right part of the record when a different track is chosen.

There are two parts to the setup:

- The needle hangs above the turntable, and can move left and right, and forwards and backwards, across the record, like the claw of a claw machine.
  It keeps track of its position as a pair of coordinates `(x, y)`, with the origin at the center of the record.
- An optical system keeps track of where the needle is, and of where the previous or next song begins.
  Since the record spins, it measures the distance along the radius, and the angle, between the two points.

Turndit needs to know the new position of the needle when a different track is chosen.

Every position in this exercise is a point in the plane, stored as a complex number `x + yi` of type `complex(kind(1d0))`, so that both parts are `double precision`.

The file `tracking_turntable.f90` already declares all five functions, but each one returns `(-99.0d0, -99.0d0)`.
Angles are in radians, and every distance and angle is `double precision`.
Trigonometric results are rarely exact, so the tests accept results within `1d-8` of the expected values.

## 1. Construct a complex number from Cartesian coordinates

Complete the `from_cartesian` function, which takes two `double precision` coordinates, `x` and `y`, and returns the complex number `x + yi`.

```fortran
from_cartesian(4.5d0, -7.3d0)
! => (4.5d0, -7.3d0)
```

## 2. Construct a complex number from polar coordinates

Complete the `from_polar` function, which takes a distance from the origin, `r`, and an angle, `theta`, both `double precision`, and returns the complex number of the point at that distance and angle.

```fortran
from_polar(3d0, acos(-1d0) / 2)
! => (0.0d0, 3.0d0), approximately
```

## 3. Rotate a point

Complete the `rotate` function, which takes a point, `position`, a `complex(kind(1d0))`, and an angle, `theta`, a `double precision`.
It returns the point rotated around the origin by `theta`, counterclockwise for a positive angle.

```fortran
rotate((1d0, 1d0), acos(-1d0))
! => (-1.0d0, -1.0d0), approximately
```

## 4. Displace a point along its radius

Complete the `displace_radially` function, which takes a point, `position`, a `complex(kind(1d0))`, and a distance, `distance`, a `double precision`.
It returns the point moved along the line from the origin through `position`: outwards by `distance` if it is positive, or inwards if it is negative.
`position` is never the origin, and a move inwards never reaches it.

```fortran
displace_radially((1d0, 1d0), sqrt(2d0))
! => (2.0d0, 2.0d0), approximately
```

## 5. Find the song

Complete the `find_song` function, which takes the position of the needle, `position`, a `complex(kind(1d0))`, then the distance along the radius, `distance`, and the angle, `theta`, from the needle to the beginning of the song, both `double precision`.
It returns the new position of the needle: first displaced along its radius by `distance`, then rotated by `theta`.

```fortran
find_song((0d0, 1d0), 3d0, -acos(-1d0) / 2)
! => (4.0d0, 0.0d0), approximately
```
