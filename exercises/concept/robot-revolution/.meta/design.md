# Design

## Goal

Teach the `linear-algebra` concept: vectors and matrices of `double precision`, with `norm2`, `dot_product`, `matmul` and a rotation matrix.

## Learning objectives

- Normalize vectors with `norm2`, using `dim` to work on each column of a matrix.
- Build a rotation matrix with `sin`, `cos` and `reshape`, and apply it with `matmul`.
- Use `dot_product` to check whether two directions are the same.
- Compare floating-point results with a tolerance.
- Add a vector to every column of a matrix with `spread`.

## Out of scope

- `transpose`, which the `multi-dimensional-arrays` concept already practises, and which no task needs.
- Cross products, and solving equations, which are in `about.md` only.

## Concepts

- `linear-algebra`: `dot_product`, `norm2`, `matmul`, rotation matrices with `sin` and `cos`, and comparing with a tolerance.

## Prerequisites

- `multi-dimensional-arrays`: matrices, `reshape`, sections, `size` with `dim` and `spread`; and through it `array-operations`, `arrays`, `numbers` and the rest of the chain.

## Notes for maintainers

- Adapted from `julia/robot-revolution`, with the same four tasks and test cases, plus:
  - for task 1, directions that already have length 1, and directions of different lengths;
  - for task 2, a clockwise quarter turn;
  - for task 3, a short direction that the robot faces;
  - for task 4, a negative position.
- Julia takes a vector of vectors in task 1; here the directions are the columns of a matrix, which `reshape` fills in order.
- The harness cannot compare `double precision` matrices, so the test program has its own function, `test_close`, which checks the shape and then every element within `1d-9`, and passes a logical to `assert_equal`.
  A failure message therefore shows only `T` and `F`, so each description names the inputs.
- The test program also has its own `test_orientation`, the orientation matrix from the instructions, so that the tests of tasks 2 to 4 do not depend on the student's task 1.
  Both names begin with `test_`, so they are unlikely to clash with names in the student's module.
- The 4 tests of `robot_oriented` that expect `.false.` pass on the stub, which is unavoidable for a logical result; the other 16 fail.
- Two tests of `robot_oriented` face at 1 radian, with directions at 1 and 1.01 radians, to catch an exact `==` and a tolerance that is far too big.
