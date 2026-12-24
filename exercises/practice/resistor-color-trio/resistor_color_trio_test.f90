! These tests are auto-generated with test data from:
! https://github.com/exercism/problem-specifications/blob/main/exercises/resistor-color-trio/canonical-data.json
! File last updated on 2026-12-24T16:40:18+00:00

program resistor_color_trio_test_main
  use TesterMain
  use resistor_color_trio

  implicit none

  ! Test 1: Orange and orange and black
  call assert_equal("33 ohms", &
    label([character(len=6) :: "orange", "orange", "black"]), &
    "Orange and orange and black")

  ! Test 2: Blue and grey and brown
  call assert_equal("680 ohms", &
    label([character(len=6) :: "blue", "grey", "brown"]), &
    "Blue and grey and brown")

  ! Test 3: Red and black and red
  call assert_equal("2 kiloohms", &
    label([character(len=6) :: "red", "black", "red"]), &
    "Red and black and red")

  ! Test 4: Green and brown and orange
  call assert_equal("51 kiloohms", &
    label([character(len=6) :: "green", "brown", "orange"]), &
    "Green and brown and orange")

  ! Test 5: Yellow and violet and yellow
  call assert_equal("470 kiloohms", &
    label([character(len=6) :: "yellow", "violet", "yellow"]), &
    "Yellow and violet and yellow")

  ! Test 6: Blue and violet and blue
  call assert_equal("67 megaohms", &
    label([character(len=6) :: "blue", "violet", "blue"]), &
    "Blue and violet and blue")

  ! Test 7: Minimum possible value
  call assert_equal("0 ohms", &
    label([character(len=6) :: "black", "black", "black"]), &
    "Minimum possible value")

  ! Test 8: Maximum possible value
  call assert_equal("99 gigaohms", &
    label([character(len=6) :: "white", "white", "white"]), &
    "Maximum possible value")

  ! Test 9: First two colors make an invalid octal number
  call assert_equal("8 ohms", &
    label([character(len=6) :: "black", "grey", "black"]), &
    "First two colors make an invalid octal number")

  ! Test 10: Ignore extra colors
  call assert_equal("650 kiloohms", &
    label([character(len=6) :: "blue", "green", "yellow", "orange"]), &
    "Ignore extra colors")

  call test_report()

end program
