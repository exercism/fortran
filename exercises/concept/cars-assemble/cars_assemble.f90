module cars_assemble
  implicit none

contains

  ! Task 1
  double precision function success_rate(speed)
    integer, intent(in) :: speed

    success_rate = -1.0d0 ! Replace this line with your implementation
  end function success_rate

  ! Task 2
  double precision function production_rate_per_hour(speed)
    integer, intent(in) :: speed

    production_rate_per_hour = -1.0d0 ! Replace this line with your implementation
  end function production_rate_per_hour

  ! Task 3
  integer function working_items_per_minute(speed)
    integer, intent(in) :: speed

    working_items_per_minute = -1 ! Replace this line with your implementation
  end function working_items_per_minute

end module cars_assemble
