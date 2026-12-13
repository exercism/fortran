module log_levels
  implicit none

contains

  ! Task 1
  function message(line) result(msg)
    character(len=*), intent(in) :: line
    character(len=:), allocatable :: msg

    msg = "" ! Replace this line with your implementation
  end function message

  ! Task 2
  function log_level(line) result(level)
    character(len=*), intent(in) :: line
    character(len=:), allocatable :: level

    level = "" ! Replace this line with your implementation
  end function log_level

  ! Task 3
  function reformat(line) result(formatted)
    character(len=*), intent(in) :: line
    character(len=:), allocatable :: formatted

    formatted = "" ! Replace this line with your implementation
  end function reformat

end module log_levels
