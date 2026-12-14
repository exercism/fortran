module pipers_pie
  implicit none

contains

  ! Task 1
  recursive integer function factorial(n) result(answer)
    integer, intent(in) :: n

    if (n == 0) then
      answer = 1
    else
      answer = n * factorial(n - 1)
    end if
  end function factorial

  ! Task 2
  recursive integer function double_factorial(n) result(answer)
    integer, intent(in) :: n

    if (n <= 1) then
      answer = 1
    else
      answer = n * double_factorial(n - 2)
    end if
  end function double_factorial

  ! Task 3
  recursive double precision function pipers_pi(limit) result(approximation)
    integer, intent(in) :: limit

    if (limit == 0) then
      approximation = 2d0
    else
      approximation = pipers_pi(limit - 1) &
        + 2d0 * dble(factorial(limit)) / dble(double_factorial(2 * limit + 1))
    end if
  end function pipers_pi

end module pipers_pie
