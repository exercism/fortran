module lillys_lasagna_leftovers
  implicit none

contains

  ! Task 1
  integer function preparation_time(num_layers, minutes_per_layer)
    integer, intent(in) :: num_layers
    integer, intent(in), optional :: minutes_per_layer

    preparation_time = -1 ! Replace this line with your implementation
  end function preparation_time

  ! Task 2
  integer function remaining_minutes_in_oven(cooking_style)
    character(len=*), intent(in), optional :: cooking_style

    remaining_minutes_in_oven = -1 ! Replace this line with your implementation
  end function remaining_minutes_in_oven

  ! Task 3
  integer function split_leftovers(weight, human, alien)
    integer, intent(in) :: weight
    integer, intent(in), optional :: human
    integer, intent(in), optional :: alien

    split_leftovers = -1 ! Replace this line with your implementation
  end function split_leftovers

  ! Task 4
  subroutine share_leftovers(weight, people, portion, remainder)
    integer, intent(in) :: weight
    integer, intent(in) :: people
    integer, intent(out) :: portion
    integer, intent(out), optional :: remainder

    portion = -1 ! Replace this line with your implementation
  end subroutine share_leftovers

end module lillys_lasagna_leftovers
