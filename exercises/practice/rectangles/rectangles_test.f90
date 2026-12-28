! These tests are auto-generated with test data from:
! https://github.com/exercism/problem-specifications/blob/main/exercises/rectangles/canonical-data.json
! File last updated on 2026-12-28T16:38:01+00:00

program rectangles_test_main
  use TesterMain
  use rectangles

  implicit none

  ! Test 1: no rows
  call assert_equal(0, &
    count_rectangles(reshape([character(len=1) ::], [0, 0], order=[2, 1])), &
    "no rows")

  ! Test 2: no columns
  call assert_equal(0, &
    count_rectangles(reshape([character(len=1) ::], [1, 0], order=[2, 1])), &
    "no columns")

  ! Test 3: no rectangles
  call assert_equal(0, &
    count_rectangles(reshape([character(len=1) :: " "], [1, 1], order=[2, 1])), &
    "no rectangles")

  ! Test 4: one rectangle
  call assert_equal(1, &
    count_rectangles(reshape([character(len=1) :: &
      "+", "-", "+", &
      "|", " ", "|", &
      "+", "-", "+"], [3, 3], order=[2, 1])), &
    "one rectangle")

  ! Test 5: two rectangles without shared parts
  call assert_equal(2, &
    count_rectangles(reshape([character(len=1) :: &
      " ", " ", "+", "-", "+", &
      " ", " ", "|", " ", "|", &
      "+", "-", "+", "-", "+", &
      "|", " ", "|", " ", " ", &
      "+", "-", "+", " ", " "], [5, 5], order=[2, 1])), &
    "two rectangles without shared parts")

  ! Test 6: five rectangles with shared parts
  call assert_equal(5, &
    count_rectangles(reshape([character(len=1) :: &
      " ", " ", "+", "-", "+", &
      " ", " ", "|", " ", "|", &
      "+", "-", "+", "-", "+", &
      "|", " ", "|", " ", "|", &
      "+", "-", "+", "-", "+"], [5, 5], order=[2, 1])), &
    "five rectangles with shared parts")

  ! Test 7: rectangle of height 1 is counted
  call assert_equal(1, &
    count_rectangles(reshape([character(len=1) :: &
      "+", "-", "-", "+", &
      "+", "-", "-", "+"], [2, 4], order=[2, 1])), &
    "rectangle of height 1 is counted")

  ! Test 8: rectangle of width 1 is counted
  call assert_equal(1, &
    count_rectangles(reshape([character(len=1) :: &
      "+", "+", &
      "|", "|", &
      "+", "+"], [3, 2], order=[2, 1])), &
    "rectangle of width 1 is counted")

  ! Test 9: 1x1 square is counted
  call assert_equal(1, &
    count_rectangles(reshape([character(len=1) :: "+", "+", "+", "+"], [2, 2], order=[2, 1])), &
    "1x1 square is counted")

  ! Test 10: only complete rectangles are counted
  call assert_equal(1, &
    count_rectangles(reshape([character(len=1) :: &
      " ", " ", "+", "-", "+", &
      " ", " ", " ", " ", "|", &
      "+", "-", "+", "-", "+", &
      "|", " ", "|", " ", "-", &
      "+", "-", "+", "-", "+"], [5, 5], order=[2, 1])), &
    "only complete rectangles are counted")

  ! Test 11: rectangles can be of different sizes
  call assert_equal(3, &
    count_rectangles(reshape([character(len=1) :: &
      "+", "-", "-", "-", "-", "-", "-", "+", "-", "-", "-", "-", "+", &
      "|", " ", " ", " ", " ", " ", " ", "|", " ", " ", " ", " ", "|", &
      "+", "-", "-", "-", "+", "-", "-", "+", " ", " ", " ", " ", "|", &
      "|", " ", " ", " ", "|", " ", " ", " ", " ", " ", " ", " ", "|", &
      "+", "-", "-", "-", "+", "-", "-", "-", "-", "-", "-", "-", "+"], [5, 13], order=[2, 1])), &
    "rectangles can be of different sizes")

  ! Test 12: corner is required for a rectangle to be complete
  call assert_equal(2, &
    count_rectangles(reshape([character(len=1) :: &
      "+", "-", "-", "-", "-", "-", "-", "+", "-", "-", "-", "-", "+", &
      "|", " ", " ", " ", " ", " ", " ", "|", " ", " ", " ", " ", "|", &
      "+", "-", "-", "-", "-", "-", "-", "+", " ", " ", " ", " ", "|", &
      "|", " ", " ", " ", "|", " ", " ", " ", " ", " ", " ", " ", "|", &
      "+", "-", "-", "-", "+", "-", "-", "-", "-", "-", "-", "-", "+"], [5, 13], order=[2, 1])), &
    "corner is required for a rectangle to be complete")

  ! Test 13: large input with many rectangles
  call assert_equal(60, &
    count_rectangles(reshape([character(len=1) :: &
      "+", "-", "-", "-", "+", "-", "-", "+", "-", "-", "-", "-", "+", &
      "|", " ", " ", " ", "+", "-", "-", "+", "-", "-", "-", "-", "+", &
      "+", "-", "-", "-", "+", "-", "-", "+", " ", " ", " ", " ", "|", &
      "|", " ", " ", " ", "+", "-", "-", "+", "-", "-", "-", "-", "+", &
      "+", "-", "-", "-", "+", "-", "-", "+", "-", "-", "+", "-", "+", &
      "+", "-", "-", "-", "+", "-", "-", "+", "-", "-", "+", "-", "+", &
      "+", "-", "-", "-", "-", "-", "-", "+", " ", " ", "|", " ", "|", &
      " ", " ", " ", " ", " ", " ", " ", " ", " ", " ", "+", "-", "+"], [8, 13], order=[2, 1])), &
    "large input with many rectangles")

  ! Test 14: rectangles must have four sides
  call assert_equal(5, &
    count_rectangles(reshape([character(len=1) :: &
      "+", "-", "+", " ", "+", "-", "+", &
      "|", " ", "|", " ", "|", " ", "|", &
      "+", "-", "+", "-", "+", "-", "+", &
      " ", " ", "|", " ", "|", " ", " ", &
      "+", "-", "+", "-", "+", "-", "+", &
      "|", " ", "|", " ", "|", " ", "|", &
      "+", "-", "+", " ", "+", "-", "+"], [7, 7], order=[2, 1])), &
    "rectangles must have four sides")

  call test_report()

end program
