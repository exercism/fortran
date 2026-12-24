! These tests are auto-generated with test data from:
! https://github.com/exercism/problem-specifications/blob/main/exercises/resistor-color/canonical-data.json
! File last updated on 2026-12-24T16:02:52+00:00

program resistor_color_test_main
  use TesterMain
  use resistor_color

  implicit none

  ! Test 1: Black
  call assert_equal(0, &
    color_code("black"), &
    "Black")

  ! Test 2: White
  call assert_equal(9, &
    color_code("white"), &
    "White")

  ! Test 3: Orange
  call assert_equal(3, &
    color_code("orange"), &
    "Orange")

  ! Test 4: Colors
  call assert_equal([character(len=6) :: "black", "brown", "red", "orange", "yellow", "green", "blue", "violet", "grey", "white"], &
    colors(), &
    "Colors")

  call test_report()

end program
