module squeaky_clean
  implicit none

contains

  ! Tasks 1 to 4
  function transform(c) result(cleaned)
    character, intent(in) :: c
    character(len=:), allocatable :: cleaned

    cleaned = "#" ! Replace this line with your implementation
  end function transform

  ! Task 5
  function clean(identifier) result(cleaned)
    character(len=*), intent(in) :: identifier
    character(len=:), allocatable :: cleaned

    cleaned = "#" ! Replace this line with your implementation
  end function clean

  ! Task 6
  logical function is_clean(identifier)
    character(len=*), intent(in) :: identifier

    is_clean = .false. ! Replace this line with your implementation
  end function is_clean

end module squeaky_clean
