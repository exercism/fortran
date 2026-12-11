module lasagna
  implicit none

  integer, parameter :: expected_bake_time = 60
  integer, parameter :: time_per_layer = 2

contains

  integer function preparation_time(layers)
    integer, intent(in) :: layers

    preparation_time = time_per_layer * layers
  end function preparation_time

  integer function remaining_time(time_in_oven)
    integer, intent(in) :: time_in_oven

    remaining_time = expected_bake_time - time_in_oven
  end function remaining_time

  integer function total_working_time(layers, time_in_oven)
    integer, intent(in) :: layers
    integer, intent(in) :: time_in_oven

    total_working_time = preparation_time(layers) + time_in_oven
  end function total_working_time

end module lasagna
