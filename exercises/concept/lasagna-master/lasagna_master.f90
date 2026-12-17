module lasagna_master
  implicit none

contains

  ! Task 1
  integer function preparation_time(layers, minutes_per_layer)
    character(len=*), intent(in) :: layers(:)
    integer, intent(in) :: minutes_per_layer

    preparation_time = -1 ! Replace this line with your implementation
  end function preparation_time

  ! Task 2
  subroutine quantities(layers, noodles, sauce)
    character(len=*), intent(in) :: layers(:)
    integer, intent(out) :: noodles
    double precision, intent(out) :: sauce

    ! Replace these two lines with your implementation
    noodles = -1
    sauce = -1.0d0
  end subroutine quantities

  ! Task 3
  subroutine add_secret_ingredient(friends_list, my_list)
    character(len=*), intent(in) :: friends_list(:)
    character(len=*), intent(inout) :: my_list(:)

    ! Replace this line with your implementation
  end subroutine add_secret_ingredient

  ! Task 4
  subroutine scale_recipe(amounts, portions, scaled)
    double precision, intent(in) :: amounts(:)
    integer, intent(in) :: portions
    double precision, intent(out) :: scaled(:)

    scaled = -1.0d0 ! Replace this line with your implementation
  end subroutine scale_recipe

end module lasagna_master
