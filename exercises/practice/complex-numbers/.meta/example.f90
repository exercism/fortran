module complex_numbers
  implicit none
  private
  public :: complex_number, real_part, imaginary_part, conjugate, abs, exp
  public :: operator(+), operator(-), operator(*), operator(/)

  integer, parameter :: dp = kind(1.0d0)

  type :: complex_number
    real(dp) :: re, im
  end type complex_number

  interface operator(+)
    module procedure add_complex, add_complex_real, add_real_complex
  end interface

  interface operator(-)
    module procedure sub_complex, sub_complex_real, sub_real_complex
  end interface

  interface operator(*)
    module procedure mul_complex, mul_complex_real, mul_real_complex
  end interface

  interface operator(/)
    module procedure div_complex, div_complex_real, div_real_complex
  end interface

  interface abs
    module procedure abs_complex
  end interface

  interface exp
    module procedure exp_complex
  end interface

contains

  pure function real_part(z) result(res)
    type(complex_number), intent(in) :: z
    real(dp) :: res

    res = z%re
  end function real_part

  pure function imaginary_part(z) result(res)
    type(complex_number), intent(in) :: z
    real(dp) :: res

    res = z%im
  end function imaginary_part

  pure function conjugate(z) result(res)
    type(complex_number), intent(in) :: z
    type(complex_number) :: res

    res = complex_number(z%re, -z%im)
  end function conjugate

  pure function abs_complex(z) result(res)
    type(complex_number), intent(in) :: z
    real(dp) :: res

    res = hypot(z%re, z%im)
  end function abs_complex

  ! Euler's formula: e^(a + b * i) = e^a * (cos(b) + i * sin(b))
  pure function exp_complex(z) result(res)
    type(complex_number), intent(in) :: z
    type(complex_number) :: res

    res = exp(z%re) * complex_number(cos(z%im), sin(z%im))
  end function exp_complex

  pure function add_complex(z1, z2) result(res)
    type(complex_number), intent(in) :: z1, z2
    type(complex_number) :: res

    res = complex_number(z1%re + z2%re, z1%im + z2%im)
  end function add_complex

  pure function add_complex_real(z, x) result(res)
    type(complex_number), intent(in) :: z
    real(dp), intent(in) :: x
    type(complex_number) :: res

    res = complex_number(z%re + x, z%im)
  end function add_complex_real

  pure function add_real_complex(x, z) result(res)
    real(dp), intent(in) :: x
    type(complex_number), intent(in) :: z
    type(complex_number) :: res

    res = z + x
  end function add_real_complex

  pure function sub_complex(z1, z2) result(res)
    type(complex_number), intent(in) :: z1, z2
    type(complex_number) :: res

    res = complex_number(z1%re - z2%re, z1%im - z2%im)
  end function sub_complex

  pure function sub_complex_real(z, x) result(res)
    type(complex_number), intent(in) :: z
    real(dp), intent(in) :: x
    type(complex_number) :: res

    res = complex_number(z%re - x, z%im)
  end function sub_complex_real

  pure function sub_real_complex(x, z) result(res)
    real(dp), intent(in) :: x
    type(complex_number), intent(in) :: z
    type(complex_number) :: res

    res = complex_number(x - z%re, -z%im)
  end function sub_real_complex

  pure function mul_complex(z1, z2) result(res)
    type(complex_number), intent(in) :: z1, z2
    type(complex_number) :: res

    res = complex_number(z1%re * z2%re - z1%im * z2%im, z1%im * z2%re + z1%re * z2%im)
  end function mul_complex

  pure function mul_complex_real(z, x) result(res)
    type(complex_number), intent(in) :: z
    real(dp), intent(in) :: x
    type(complex_number) :: res

    res = complex_number(z%re * x, z%im * x)
  end function mul_complex_real

  pure function mul_real_complex(x, z) result(res)
    real(dp), intent(in) :: x
    type(complex_number), intent(in) :: z
    type(complex_number) :: res

    res = z * x
  end function mul_real_complex

  ! Multiply by the conjugate, to make the denominator real
  pure function div_complex(z1, z2) result(res)
    type(complex_number), intent(in) :: z1, z2
    type(complex_number) :: res

    res = (z1 * conjugate(z2)) / (z2%re**2 + z2%im**2)
  end function div_complex

  pure function div_complex_real(z, x) result(res)
    type(complex_number), intent(in) :: z
    real(dp), intent(in) :: x
    type(complex_number) :: res

    res = complex_number(z%re / x, z%im / x)
  end function div_complex_real

  pure function div_real_complex(x, z) result(res)
    real(dp), intent(in) :: x
    type(complex_number), intent(in) :: z
    type(complex_number) :: res

    res = complex_number(x, 0.0_dp) / z
  end function div_real_complex

end module complex_numbers
