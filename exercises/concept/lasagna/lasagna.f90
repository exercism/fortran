module lasagna
  implicit none

  ! Task 1
  integer, parameter :: expected_bake_time = -1 ! Replace -1 with the correct value

contains

  ! Task 2
  integer function preparation_time(layers)
    integer, intent(in) :: layers

    preparation_time = -1 ! Replace this line with your implementation
  end function preparation_time

  ! Task 3
  integer function remaining_time(time_in_oven)
    integer, intent(in) :: time_in_oven

    remaining_time = -1 ! Replace this line with your implementation
  end function remaining_time

  ! Task 4
  integer function total_working_time(layers, time_in_oven)
    integer, intent(in) :: layers
    integer, intent(in) :: time_in_oven

    total_working_time = -1 ! Replace this line with your implementation
  end function total_working_time

end module lasagna
