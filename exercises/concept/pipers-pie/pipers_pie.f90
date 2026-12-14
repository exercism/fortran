module pipers_pie
  implicit none

contains

  ! Task 1
  integer function factorial(n)
    integer, intent(in) :: n

    factorial = -1 ! Replace this line with your implementation
  end function factorial

  ! Task 2
  integer function double_factorial(n)
    integer, intent(in) :: n

    double_factorial = -1 ! Replace this line with your implementation
  end function double_factorial

  ! Task 3
  double precision function pipers_pi(limit)
    integer, intent(in) :: limit

    pipers_pi = -1d0 ! Replace this line with your implementation
  end function pipers_pi

end module pipers_pie
