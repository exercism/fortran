module secrets
  implicit none

contains

  ! Task 1
  integer function shift_back(value, amount)
    integer, intent(in) :: value
    integer, intent(in) :: amount

    shift_back = -1 ! Replace this line with your implementation
  end function shift_back

  ! Task 2
  integer function set_bits(value, mask)
    integer, intent(in) :: value
    integer, intent(in) :: mask

    set_bits = -1 ! Replace this line with your implementation
  end function set_bits

  ! Task 3
  integer function flip_bits(value, mask)
    integer, intent(in) :: value
    integer, intent(in) :: mask

    flip_bits = -1 ! Replace this line with your implementation
  end function flip_bits

  ! Task 4
  integer function clear_bits(value, mask)
    integer, intent(in) :: value
    integer, intent(in) :: mask

    clear_bits = -1 ! Replace this line with your implementation
  end function clear_bits

  ! Task 5
  logical function is_bit_set(value, position)
    integer, intent(in) :: value
    integer, intent(in) :: position

    is_bit_set = .false. ! Replace this line with your implementation
  end function is_bit_set

  ! Task 6
  integer function count_set_bits(value)
    integer, intent(in) :: value

    count_set_bits = -1 ! Replace this line with your implementation
  end function count_set_bits

end module secrets
