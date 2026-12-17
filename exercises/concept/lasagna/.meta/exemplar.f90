module lasagna
  implicit none

  ! Task 1
  integer, parameter :: expected_bake_time = 60
  integer, parameter :: time_per_layer = 2

contains

  ! Task 2
  integer function preparation_time(layers)
    integer, intent(in) :: layers

    preparation_time = time_per_layer * layers
  end function preparation_time

  ! Task 3
  integer function remaining_time(time_in_oven)
    integer, intent(in) :: time_in_oven

    remaining_time = expected_bake_time - time_in_oven
  end function remaining_time

  ! Task 4
  integer function total_working_time(layers, time_in_oven)
    integer, intent(in) :: layers
    integer, intent(in) :: time_in_oven

    total_working_time = preparation_time(layers) + time_in_oven
  end function total_working_time

end module lasagna
