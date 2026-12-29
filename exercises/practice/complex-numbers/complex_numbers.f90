module complex_numbers
  implicit none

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

  function real_part(z) result(res)
    type(complex_number), intent(in) :: z
    real(dp) :: res

    res = -99.0_dp ! Replace this line in your implementation
  end function real_part

  function imaginary_part(z) result(res)
    type(complex_number), intent(in) :: z
    real(dp) :: res

    res = -99.0_dp ! Replace this line in your implementation
  end function imaginary_part

  function conjugate(z) result(res)
    type(complex_number), intent(in) :: z
    type(complex_number) :: res

    res = complex_number(-99.0_dp, -99.0_dp) ! Replace this line in your implementation
  end function conjugate

  function abs_complex(z) result(res)
    type(complex_number), intent(in) :: z
    real(dp) :: res

    res = -99.0_dp ! Replace this line in your implementation
  end function abs_complex

  function exp_complex(z) result(res)
    type(complex_number), intent(in) :: z
    type(complex_number) :: res

    res = complex_number(-99.0_dp, -99.0_dp) ! Replace this line in your implementation
  end function exp_complex

  function add_complex(z1, z2) result(res)
    type(complex_number), intent(in) :: z1, z2
    type(complex_number) :: res

    res = complex_number(-99.0_dp, -99.0_dp) ! Replace this line in your implementation
  end function add_complex

  function add_complex_real(z, x) result(res)
    type(complex_number), intent(in) :: z
    real(dp), intent(in) :: x
    type(complex_number) :: res

    res = complex_number(-99.0_dp, -99.0_dp) ! Replace this line in your implementation
  end function add_complex_real

  function add_real_complex(x, z) result(res)
    real(dp), intent(in) :: x
    type(complex_number), intent(in) :: z
    type(complex_number) :: res

    res = complex_number(-99.0_dp, -99.0_dp) ! Replace this line in your implementation
  end function add_real_complex

  function sub_complex(z1, z2) result(res)
    type(complex_number), intent(in) :: z1, z2
    type(complex_number) :: res

    res = complex_number(-99.0_dp, -99.0_dp) ! Replace this line in your implementation
  end function sub_complex

  function sub_complex_real(z, x) result(res)
    type(complex_number), intent(in) :: z
    real(dp), intent(in) :: x
    type(complex_number) :: res

    res = complex_number(-99.0_dp, -99.0_dp) ! Replace this line in your implementation
  end function sub_complex_real

  function sub_real_complex(x, z) result(res)
    real(dp), intent(in) :: x
    type(complex_number), intent(in) :: z
    type(complex_number) :: res

    res = complex_number(-99.0_dp, -99.0_dp) ! Replace this line in your implementation
  end function sub_real_complex

  function mul_complex(z1, z2) result(res)
    type(complex_number), intent(in) :: z1, z2
    type(complex_number) :: res

    res = complex_number(-99.0_dp, -99.0_dp) ! Replace this line in your implementation
  end function mul_complex

  function mul_complex_real(z, x) result(res)
    type(complex_number), intent(in) :: z
    real(dp), intent(in) :: x
    type(complex_number) :: res

    res = complex_number(-99.0_dp, -99.0_dp) ! Replace this line in your implementation
  end function mul_complex_real

  function mul_real_complex(x, z) result(res)
    real(dp), intent(in) :: x
    type(complex_number), intent(in) :: z
    type(complex_number) :: res

    res = complex_number(-99.0_dp, -99.0_dp) ! Replace this line in your implementation
  end function mul_real_complex

  function div_complex(z1, z2) result(res)
    type(complex_number), intent(in) :: z1, z2
    type(complex_number) :: res

    res = complex_number(-99.0_dp, -99.0_dp) ! Replace this line in your implementation
  end function div_complex

  function div_complex_real(z, x) result(res)
    type(complex_number), intent(in) :: z
    real(dp), intent(in) :: x
    type(complex_number) :: res

    res = complex_number(-99.0_dp, -99.0_dp) ! Replace this line in your implementation
  end function div_complex_real

  function div_real_complex(x, z) result(res)
    real(dp), intent(in) :: x
    type(complex_number), intent(in) :: z
    type(complex_number) :: res

    res = complex_number(-99.0_dp, -99.0_dp) ! Replace this line in your implementation
  end function div_real_complex

end module complex_numbers
