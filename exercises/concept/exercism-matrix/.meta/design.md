# Design

## Goal

Teach the `multi-dimensional-arrays` concept: building matrices with `reshape`, working on their rows, columns and blocks, and reducing and transforming them.

## Learning objectives

- Build a matrix with `reshape`, giving `order=[2, 1]` to fill it row by row.
- Assign to and read from sections of rows, including a range that runs backwards.
- Put smaller matrices into blocks of a larger one, using `size` with `dim`.
- Count along one dimension with `count` and `dim=1`, and spread the result over the rows with `spread`.
- Swap rows and columns with `transpose`.

## Out of scope

- Arrays of more than two dimensions, `maxloc` on a matrix, and nested loops over a matrix, which are in `about.md` only.
- Rendering the matrix as a string, Julia's task 5, which practises strings more than matrices: a new task 5 practises `transpose` instead.
- Changing the logo in place, Julia's `frown!`, with `intent(inout)` from the `subroutines` concept: every task is a function.
- `merge`, which belongs to the `array-masks` concept: since every dot is `1`, task 4 multiplies by the counts instead.

## Concepts

- `multi-dimensional-arrays`: matrices, `reshape`, column-major order, `shape` and `size` with `dim`, row and column sections, reductions along a dimension, `transpose` and `spread`.

## Prerequisites

- `allocatable-arrays`, and through it `array-operations`, for whole-array arithmetic and reductions, `arrays`, `loops`, `conditionals`, `numbers`, `booleans` and `basics`.
  No task needs an allocatable array; `allocatable-arrays` is a prerequisite only because of the order of the syllabus.

## Notes for maintainers

- Adapted from `julia/exercism-matrix`, with the same logo, frown and sticker wall.
  Julia's frown changes four elements; here the instructions describe it as turning rows 7 to 9 upside down, which gives the same matrix and practises a backward section.
- Julia's `colpixelcount` test on the sticker wall is dropped, since it would make task 4 depend on task 3; the tests of task 4 use small matrices and the logo instead.
- The test program makes the logo with its own function, `test_logo`, so that the tests of tasks 2 to 5 do not depend on the student's task 1.
  The name is unlikely to clash with any name in the student's module.
- The stub declares the shape of every result, so the tests do not check shapes: those tests would pass on the stub.
  Tests of `sum(..., dim=2)` for tasks 1 and 3 give a shorter failure message than the whole matrix, which the website cuts to 80 characters.
- The stub's placeholders fill every result with `-1`, which no test expects, so every test fails on the stub.
