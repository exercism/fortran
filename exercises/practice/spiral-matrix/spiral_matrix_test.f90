! These tests are auto-generated with test data from:
! https://github.com/exercism/problem-specifications/blob/main/exercises/spiral-matrix/canonical-data.json
! File last updated on 2026-12-24T17:22:43+00:00

program spiral_matrix_test_main
  use TesterMain
  use spiral_matrix

  implicit none

  ! Test 1: empty spiral
  call assert_equal( &
    reshape([integer ::], [0, 0], order=[2, 1]), &
    spiral(0), &
    "empty spiral")

  ! Test 2: trivial spiral
  call assert_equal( &
    reshape([1], [1, 1], order=[2, 1]), &
    spiral(1), &
    "trivial spiral")

  ! Test 3: spiral of size 2
  call assert_equal( &
    reshape([1, 2, 4, 3], [2, 2], order=[2, 1]), &
    spiral(2), &
    "spiral of size 2")

  ! Test 4: spiral of size 3
  call assert_equal( &
    reshape([1, 2, 3, 8, 9, 4, 7, 6, 5], [3, 3], order=[2, 1]), &
    spiral(3), &
    "spiral of size 3")

  ! Test 5: spiral of size 4
  call assert_equal( &
    reshape([&
      1, 2, 3, 4, &
      12, 13, 14, 5, &
      11, 16, 15, 6, &
      10, 9, 8, 7], [4, 4], order=[2, 1]), &
    spiral(4), &
    "spiral of size 4")

  ! Test 6: spiral of size 5
  call assert_equal( &
    reshape([&
      1, 2, 3, 4, 5, &
      16, 17, 18, 19, 6, &
      15, 24, 25, 20, 7, &
      14, 23, 22, 21, 8, &
      13, 12, 11, 10, 9], [5, 5], order=[2, 1]), &
    spiral(5), &
    "spiral of size 5")

  call test_report()

end program
