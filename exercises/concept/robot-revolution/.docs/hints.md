# Hints

## General

- The shape of every result is already declared in `robot_revolution.f90`.
- The Fortran-lang site lists the [mathematical functions][ref-fortran-math] and the [transformational functions][ref-fortran-transform].

## 1. Orient the robot

- `norm2` with `dim` gives the length of each column.
- Each element must be divided by the length of its own column.
  `spread`, from the [Multi-dimensional Arrays concept][concept-multi-dimensional-arrays], can repeat the lengths so that they have the same shape as `vectors`.

## 2. Rotate the robot

- Build the rotation matrix from the introduction with `reshape`, as in the [Multi-dimensional Arrays concept][concept-multi-dimensional-arrays].
- The rotation matrix must come first in the matrix product.
- `angle` is already in radians, so it can go straight to `sin` and `cos`.

## 3. Check for correct orientation

- A section picks out the second column of the orientation matrix.
- The dot product of two vectors of length 1 is 1 when they point the same way.
  The second column already has length 1, but `direction` may not.
- Compare the result with 1 using a tolerance, as in the [Conditionals concept][concept-conditionals].

## 4. Find the robot's body coordinates

- `position` must be added to every column of `orientation`.
- `spread` with `dim=2` can repeat `position` as each column of a matrix.

[concept-conditionals]: https://exercism.org/tracks/fortran/concepts/conditionals
[concept-multi-dimensional-arrays]: https://exercism.org/tracks/fortran/concepts/multi-dimensional-arrays
[ref-fortran-math]: https://fortran-lang.org/learn/intrinsics/math/
[ref-fortran-transform]: https://fortran-lang.org/learn/intrinsics/transform/
