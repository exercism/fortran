! These tests are auto-generated with test data from:
! https://github.com/exercism/problem-specifications/blob/main/exercises/complex-numbers/canonical-data.json
! File last updated on 2026-12-29T18:51:43+00:00

program complex_numbers_test_main
  use TesterMain
  use complex_numbers

  implicit none

  double precision, parameter :: TEST_PI = 3.141592653589793d0
  double precision, parameter :: TEST_E = 2.718281828459045d0

  ! Real part of a purely real number
  call assert_equal(1.0d0, &
    real_part(complex_number(1.0d0, 0.0d0)), &
    "Real part of a purely real number")

  ! Real part of a purely imaginary number
  call assert_equal(0.0d0, &
    real_part(complex_number(0.0d0, 1.0d0)), &
    "Real part of a purely imaginary number")

  ! Real part of a number with real and imaginary part
  call assert_equal(1.0d0, &
    real_part(complex_number(1.0d0, 2.0d0)), &
    "Real part of a number with real and imaginary part")

  ! Imaginary part of a purely real number
  call assert_equal(0.0d0, &
    imaginary_part(complex_number(1.0d0, 0.0d0)), &
    "Imaginary part of a purely real number")

  ! Imaginary part of a purely imaginary number
  call assert_equal(1.0d0, &
    imaginary_part(complex_number(0.0d0, 1.0d0)), &
    "Imaginary part of a purely imaginary number")

  ! Imaginary part of a number with real and imaginary part
  call assert_equal(2.0d0, &
    imaginary_part(complex_number(1.0d0, 2.0d0)), &
    "Imaginary part of a number with real and imaginary part")

  ! Imaginary unit
  call assert_complex(complex_number(-1.0d0, 0.0d0), &
    complex_number(0.0d0, 1.0d0) * complex_number(0.0d0, 1.0d0), &
    "Imaginary unit")

  ! Add purely real numbers
  call assert_complex(complex_number(3.0d0, 0.0d0), &
    complex_number(1.0d0, 0.0d0) + complex_number(2.0d0, 0.0d0), &
    "Add purely real numbers")

  ! Add purely imaginary numbers
  call assert_complex(complex_number(0.0d0, 3.0d0), &
    complex_number(0.0d0, 1.0d0) + complex_number(0.0d0, 2.0d0), &
    "Add purely imaginary numbers")

  ! Add numbers with real and imaginary part
  call assert_complex(complex_number(4.0d0, 6.0d0), &
    complex_number(1.0d0, 2.0d0) + complex_number(3.0d0, 4.0d0), &
    "Add numbers with real and imaginary part")

  ! Subtract purely real numbers
  call assert_complex(complex_number(-1.0d0, 0.0d0), &
    complex_number(1.0d0, 0.0d0) - complex_number(2.0d0, 0.0d0), &
    "Subtract purely real numbers")

  ! Subtract purely imaginary numbers
  call assert_complex(complex_number(0.0d0, -1.0d0), &
    complex_number(0.0d0, 1.0d0) - complex_number(0.0d0, 2.0d0), &
    "Subtract purely imaginary numbers")

  ! Subtract numbers with real and imaginary part
  call assert_complex(complex_number(-2.0d0, -2.0d0), &
    complex_number(1.0d0, 2.0d0) - complex_number(3.0d0, 4.0d0), &
    "Subtract numbers with real and imaginary part")

  ! Multiply purely real numbers
  call assert_complex(complex_number(2.0d0, 0.0d0), &
    complex_number(1.0d0, 0.0d0) * complex_number(2.0d0, 0.0d0), &
    "Multiply purely real numbers")

  ! Multiply purely imaginary numbers
  call assert_complex(complex_number(-2.0d0, 0.0d0), &
    complex_number(0.0d0, 1.0d0) * complex_number(0.0d0, 2.0d0), &
    "Multiply purely imaginary numbers")

  ! Multiply numbers with real and imaginary part
  call assert_complex(complex_number(-5.0d0, 10.0d0), &
    complex_number(1.0d0, 2.0d0) * complex_number(3.0d0, 4.0d0), &
    "Multiply numbers with real and imaginary part")

  ! Divide purely real numbers
  call assert_complex(complex_number(0.5d0, 0.0d0), &
    complex_number(1.0d0, 0.0d0) / complex_number(2.0d0, 0.0d0), &
    "Divide purely real numbers")

  ! Divide purely imaginary numbers
  call assert_complex(complex_number(0.5d0, 0.0d0), &
    complex_number(0.0d0, 1.0d0) / complex_number(0.0d0, 2.0d0), &
    "Divide purely imaginary numbers")

  ! Divide numbers with real and imaginary part
  call assert_complex(complex_number(0.44d0, 0.08d0), &
    complex_number(1.0d0, 2.0d0) / complex_number(3.0d0, 4.0d0), &
    "Divide numbers with real and imaginary part")

  ! Absolute value of a positive purely real number
  call assert_equal(5.0d0, &
    abs(complex_number(5.0d0, 0.0d0)), &
    "Absolute value of a positive purely real number")

  ! Absolute value of a negative purely real number
  call assert_equal(5.0d0, &
    abs(complex_number(-5.0d0, 0.0d0)), &
    "Absolute value of a negative purely real number")

  ! Absolute value of a purely imaginary number with positive imaginary part
  call assert_equal(5.0d0, &
    abs(complex_number(0.0d0, 5.0d0)), &
    "Absolute value of a purely imaginary number with positive imaginary part")

  ! Absolute value of a purely imaginary number with negative imaginary part
  call assert_equal(5.0d0, &
    abs(complex_number(0.0d0, -5.0d0)), &
    "Absolute value of a purely imaginary number with negative imaginary part")

  ! Absolute value of a number with real and imaginary part
  call assert_equal(5.0d0, &
    abs(complex_number(3.0d0, 4.0d0)), &
    "Absolute value of a number with real and imaginary part")

  ! Conjugate a purely real number
  call assert_complex(complex_number(5.0d0, 0.0d0), &
    conjugate(complex_number(5.0d0, 0.0d0)), &
    "Conjugate a purely real number")

  ! Conjugate a purely imaginary number
  call assert_complex(complex_number(0.0d0, -5.0d0), &
    conjugate(complex_number(0.0d0, 5.0d0)), &
    "Conjugate a purely imaginary number")

  ! Conjugate a number with real and imaginary part
  call assert_complex(complex_number(1.0d0, -1.0d0), &
    conjugate(complex_number(1.0d0, 1.0d0)), &
    "Conjugate a number with real and imaginary part")

  ! Euler's identity/formula
  call assert_complex(complex_number(-1.0d0, 0.0d0), &
    exp(complex_number(0.0d0, TEST_PI)), &
    "Euler's identity/formula")

  ! Exponential of 0
  call assert_complex(complex_number(1.0d0, 0.0d0), &
    exp(complex_number(0.0d0, 0.0d0)), &
    "Exponential of 0")

  ! Exponential of a purely real number
  call assert_complex(complex_number(TEST_E, 0.0d0), &
    exp(complex_number(1.0d0, 0.0d0)), &
    "Exponential of a purely real number")

  ! Exponential of a number with real and imaginary part
  call assert_complex(complex_number(-2.0d0, 0.0d0), &
    exp(complex_number(log(2.0d0), TEST_PI)), &
    "Exponential of a number with real and imaginary part")

  ! Exponential resulting in a number with real and imaginary part
  call assert_complex(complex_number(1.0d0, 1.0d0), &
    exp(complex_number(log(2.0d0) / 2, TEST_PI / 4)), &
    "Exponential resulting in a number with real and imaginary part")

  ! Add real number to complex number
  call assert_complex(complex_number(6.0d0, 2.0d0), &
    complex_number(1.0d0, 2.0d0) + 5.0d0, &
    "Add real number to complex number")

  ! Add complex number to real number
  call assert_complex(complex_number(6.0d0, 2.0d0), &
    5.0d0 + complex_number(1.0d0, 2.0d0), &
    "Add complex number to real number")

  ! Subtract real number from complex number
  call assert_complex(complex_number(1.0d0, 7.0d0), &
    complex_number(5.0d0, 7.0d0) - 4.0d0, &
    "Subtract real number from complex number")

  ! Subtract complex number from real number
  call assert_complex(complex_number(-1.0d0, -7.0d0), &
    4.0d0 - complex_number(5.0d0, 7.0d0), &
    "Subtract complex number from real number")

  ! Multiply complex number by real number
  call assert_complex(complex_number(10.0d0, 25.0d0), &
    complex_number(2.0d0, 5.0d0) * 5.0d0, &
    "Multiply complex number by real number")

  ! Multiply real number by complex number
  call assert_complex(complex_number(10.0d0, 25.0d0), &
    5.0d0 * complex_number(2.0d0, 5.0d0), &
    "Multiply real number by complex number")

  ! Divide complex number by real number
  call assert_complex(complex_number(1.0d0, 10.0d0), &
    complex_number(10.0d0, 100.0d0) / 10.0d0, &
    "Divide complex number by real number")

  ! Divide real number by complex number
  call assert_complex(complex_number(2.5d0, -2.5d0), &
    5.0d0 / complex_number(1.0d0, 1.0d0), &
    "Divide real number by complex number")

  call test_report()

contains

  ! Check the real and imaginary parts separately
  subroutine assert_complex(expected, actual, description)
    type(complex_number), intent(in) :: expected, actual
    character(len=*), intent(in) :: description

    call assert_equal(expected%re, actual%re, description // " (real part)")
    call assert_equal(expected%im, actual%im, description // " (imaginary part)")
  end subroutine assert_complex

end program
