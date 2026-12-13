module party_robot
  implicit none

contains

  ! Task 1
  function welcome(name) result(message)
    character(len=*), intent(in) :: name
    character(len=:), allocatable :: message

    message = "Welcome to my party, " // name // "!"
  end function welcome

  ! Task 2
  function happy_birthday(name, age) result(message)
    character(len=*), intent(in) :: name
    integer, intent(in) :: age
    character(len=:), allocatable :: message
    character(len=200) :: buffer

    write(buffer, '("Happy birthday ", a, "! You are now ", i0, " years old!")') name, age
    message = trim(buffer)
  end function happy_birthday

  ! Task 3
  function assign_table(name, table, neighbor, direction, distance) result(message)
    character(len=*), intent(in) :: name
    integer, intent(in) :: table
    character(len=*), intent(in) :: neighbor
    character(len=*), intent(in) :: direction
    double precision, intent(in) :: distance
    character(len=:), allocatable :: message
    character(len=200) :: buffer

    write(buffer, '("You have been assigned to table ", i3.3, ".")') table
    message = welcome(name) // " " // trim(buffer)

    write(buffer, '("Your table is ", a, ", exactly ", f0.1, " meters from here.")') direction, distance
    message = message // " " // trim(buffer) // " You will be sitting next to " // neighbor // "."
  end function assign_table

  ! Task 4
  integer function table_number(card)
    character(len=*), intent(in) :: card

    read(card, *) table_number
  end function table_number

end module party_robot
