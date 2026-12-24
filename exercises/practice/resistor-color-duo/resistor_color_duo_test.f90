! These tests are auto-generated with test data from:
! https://github.com/exercism/problem-specifications/blob/main/exercises/resistor-color-duo/canonical-data.json
! File last updated on 2026-12-24T16:19:26+00:00

program resistor_color_duo_test_main
  use TesterMain
  use resistor_color_duo

  implicit none

  ! Test 1: Brown and black
  call assert_equal(10, &
    value([character(len=6) :: "brown", "black"]), &
    "Brown and black")

  ! Test 2: Blue and grey
  call assert_equal(68, &
    value([character(len=6) :: "blue", "grey"]), &
    "Blue and grey")

  ! Test 3: Yellow and violet
  call assert_equal(47, &
    value([character(len=6) :: "yellow", "violet"]), &
    "Yellow and violet")

  ! Test 4: White and red
  call assert_equal(92, &
    value([character(len=6) :: "white", "red"]), &
    "White and red")

  ! Test 5: Orange and orange
  call assert_equal(33, &
    value([character(len=6) :: "orange", "orange"]), &
    "Orange and orange")

  ! Test 6: Ignore additional colors
  call assert_equal(51, &
    value([character(len=6) :: "green", "brown", "orange"]), &
    "Ignore additional colors")

  ! Test 7: Black and brown, one-digit
  call assert_equal(1, &
    value([character(len=6) :: "black", "brown"]), &
    "Black and brown, one-digit")

  call test_report()

end program
