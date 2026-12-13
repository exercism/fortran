module squeaky_clean
  implicit none

  character(len=*), parameter :: tab = achar(9)
  character(len=*), parameter :: clean_characters = "abcdefghijklmnopqrstuvwxyz_-"

contains

  ! Tasks 1 to 4
  function transform(c) result(cleaned)
    character, intent(in) :: c
    character(len=:), allocatable :: cleaned

    if (c == "-") then
      cleaned = "_"
    else if (c == " " .or. c == tab) then
      cleaned = ""
    else if (c >= "A" .and. c <= "Z") then
      cleaned = "-" // achar(iachar(c) + 32)
    else if (c >= "0" .and. c <= "9") then
      cleaned = ""
    else
      cleaned = c
    end if
  end function transform

  ! Task 5
  function clean(identifier) result(cleaned)
    character(len=*), intent(in) :: identifier
    character(len=:), allocatable :: cleaned
    integer :: i

    cleaned = ""
    do i = 1, len(identifier)
      cleaned = cleaned // transform(identifier(i:i))
    end do
  end function clean

  ! Task 6
  logical function is_clean(identifier)
    character(len=*), intent(in) :: identifier

    is_clean = verify(identifier, clean_characters) == 0
  end function is_clean

end module squeaky_clean
