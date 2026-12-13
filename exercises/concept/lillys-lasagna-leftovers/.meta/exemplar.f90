module lillys_lasagna_leftovers
  implicit none

contains

  ! Task 1
  integer function preparation_time(num_layers, minutes_per_layer)
    integer, intent(in) :: num_layers
    integer, intent(in), optional :: minutes_per_layer
    integer :: minutes

    if (present(minutes_per_layer)) then
      minutes = minutes_per_layer
    else
      minutes = 19
    end if

    preparation_time = num_layers * minutes
  end function preparation_time

  ! Task 2
  integer function remaining_minutes_in_oven(cooking_style)
    character(len=*), intent(in), optional :: cooking_style
    character(len=:), allocatable :: style

    if (present(cooking_style)) then
      style = cooking_style
    else
      style = "normal"
    end if

    if (style == "very short") then
      remaining_minutes_in_oven = 137
    else if (style == "shorter") then
      remaining_minutes_in_oven = 237
    else if (style == "longer") then
      remaining_minutes_in_oven = 437
    else if (style == "very long") then
      remaining_minutes_in_oven = 537
    else
      remaining_minutes_in_oven = 337
    end if
  end function remaining_minutes_in_oven

  ! Task 3
  integer function split_leftovers(weight, human, alien)
    integer, intent(in) :: weight
    integer, intent(in), optional :: human
    integer, intent(in), optional :: alien
    integer :: human_containers, alien_containers

    human_containers = 10
    alien_containers = 10
    if (present(human)) human_containers = human
    if (present(alien)) alien_containers = alien

    split_leftovers = weight - human_containers - alien_containers
  end function split_leftovers

  ! Task 4
  subroutine share_leftovers(weight, people, portion, remainder)
    integer, intent(in) :: weight
    integer, intent(in) :: people
    integer, intent(out) :: portion
    integer, intent(out), optional :: remainder

    portion = weight / people
    if (present(remainder)) remainder = mod(weight, people)
  end subroutine share_leftovers

end module lillys_lasagna_leftovers
