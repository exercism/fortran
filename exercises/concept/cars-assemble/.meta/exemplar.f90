module cars_assemble
  implicit none

  integer, parameter :: cars_per_hour_at_speed_one = 221

contains

  ! Task 1
  double precision function success_rate(speed)
    integer, intent(in) :: speed

    if (speed == 0) then
      success_rate = 0.0d0
    else if (speed <= 4) then
      success_rate = 1.0d0
    else if (speed <= 8) then
      success_rate = 0.9d0
    else if (speed == 9) then
      success_rate = 0.8d0
    else
      success_rate = 0.77d0
    end if
  end function success_rate

  ! Task 2
  double precision function production_rate_per_hour(speed)
    integer, intent(in) :: speed

    production_rate_per_hour = cars_per_hour_at_speed_one * speed * success_rate(speed)
  end function production_rate_per_hour

  ! Task 3
  integer function working_items_per_minute(speed)
    integer, intent(in) :: speed

    working_items_per_minute = floor(production_rate_per_hour(speed) / 60)
  end function working_items_per_minute

end module cars_assemble
