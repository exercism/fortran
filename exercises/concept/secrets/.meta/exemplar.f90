module secrets
  implicit none

contains

  ! Task 1
  integer function shift_back(value, amount)
    integer, intent(in) :: value
    integer, intent(in) :: amount

    shift_back = shiftr(value, amount)
  end function shift_back

  ! Task 2
  integer function set_bits(value, mask)
    integer, intent(in) :: value
    integer, intent(in) :: mask

    set_bits = ior(value, mask)
  end function set_bits

  ! Task 3
  integer function flip_bits(value, mask)
    integer, intent(in) :: value
    integer, intent(in) :: mask

    flip_bits = ieor(value, mask)
  end function flip_bits

  ! Task 4
  integer function clear_bits(value, mask)
    integer, intent(in) :: value
    integer, intent(in) :: mask

    clear_bits = iand(value, not(mask))
  end function clear_bits

  ! Task 5
  logical function is_bit_set(value, position)
    integer, intent(in) :: value
    integer, intent(in) :: position

    is_bit_set = btest(value, position)
  end function is_bit_set

  ! Task 6
  integer function count_set_bits(value)
    integer, intent(in) :: value

    count_set_bits = popcnt(value)
  end function count_set_bits

end module secrets
