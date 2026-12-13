module party_robot
  implicit none

contains

  ! Task 1
  function welcome(name) result(message)
    character(len=*), intent(in) :: name
    character(len=:), allocatable :: message

    message = "" ! Replace this line with your implementation
  end function welcome

  ! Task 2
  function happy_birthday(name, age) result(message)
    character(len=*), intent(in) :: name
    integer, intent(in) :: age
    character(len=:), allocatable :: message

    message = "" ! Replace this line with your implementation
  end function happy_birthday

  ! Task 3
  function assign_table(name, table, neighbor, direction, distance) result(message)
    character(len=*), intent(in) :: name
    integer, intent(in) :: table
    character(len=*), intent(in) :: neighbor
    character(len=*), intent(in) :: direction
    double precision, intent(in) :: distance
    character(len=:), allocatable :: message

    message = "" ! Replace this line with your implementation
  end function assign_table

  ! Task 4
  integer function table_number(card)
    character(len=*), intent(in) :: card

    table_number = -1 ! Replace this line with your implementation
  end function table_number

end module party_robot
