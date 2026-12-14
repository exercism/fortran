module hyperia_forex
  implicit none

  integer, parameter :: hd_per_usd = 2000

  type :: currency_amount
    integer :: cents
    character(len=3) :: currency
  end type currency_amount

  interface operator(==)
    module procedure amounts_equal
  end interface

  interface operator(/=)
    module procedure amounts_differ
  end interface

  interface operator(<)
    module procedure amount_less
  end interface

  interface operator(>)
    module procedure amount_greater
  end interface

  interface operator(+)
    module procedure add_amounts
  end interface

  interface operator(-)
    module procedure subtract_amounts
  end interface

  interface operator(*)
    module procedure multiply_amount, multiply_amount_left
  end interface

  interface operator(/)
    module procedure divide_amount
  end interface

  interface assignment(=)
    module procedure amount_to_double
  end interface

  interface operator(.in.)
    module procedure exchange
  end interface

contains

  ! Task 1
  logical function amounts_equal(a, b)
    type(currency_amount), intent(in) :: a
    type(currency_amount), intent(in) :: b

    amounts_equal = .false. ! Replace this line with your implementation
  end function amounts_equal

  logical function amounts_differ(a, b)
    type(currency_amount), intent(in) :: a
    type(currency_amount), intent(in) :: b

    amounts_differ = .false. ! Replace this line with your implementation
  end function amounts_differ

  ! Task 2
  logical function amount_less(a, b)
    type(currency_amount), intent(in) :: a
    type(currency_amount), intent(in) :: b

    amount_less = .false. ! Replace this line with your implementation
  end function amount_less

  logical function amount_greater(a, b)
    type(currency_amount), intent(in) :: a
    type(currency_amount), intent(in) :: b

    amount_greater = .false. ! Replace this line with your implementation
  end function amount_greater

  ! Task 3
  function add_amounts(a, b) result(total)
    type(currency_amount), intent(in) :: a
    type(currency_amount), intent(in) :: b
    type(currency_amount) :: total

    total = currency_amount(-1, "") ! Replace this line with your implementation
  end function add_amounts

  function subtract_amounts(a, b) result(difference)
    type(currency_amount), intent(in) :: a
    type(currency_amount), intent(in) :: b
    type(currency_amount) :: difference

    difference = currency_amount(-1, "") ! Replace this line with your implementation
  end function subtract_amounts

  ! Task 4
  function multiply_amount(amount, factor) result(scaled)
    type(currency_amount), intent(in) :: amount
    double precision, intent(in) :: factor
    type(currency_amount) :: scaled

    scaled = currency_amount(-1, "") ! Replace this line with your implementation
  end function multiply_amount

  function multiply_amount_left(factor, amount) result(scaled)
    double precision, intent(in) :: factor
    type(currency_amount), intent(in) :: amount
    type(currency_amount) :: scaled

    scaled = currency_amount(-1, "") ! Replace this line with your implementation
  end function multiply_amount_left

  function divide_amount(amount, divisor) result(quotient)
    type(currency_amount), intent(in) :: amount
    double precision, intent(in) :: divisor
    type(currency_amount) :: quotient

    quotient = currency_amount(-1, "") ! Replace this line with your implementation
  end function divide_amount

  ! Task 5
  subroutine amount_to_double(converted, amount)
    double precision, intent(out) :: converted
    type(currency_amount), intent(in) :: amount

    converted = -1d0 ! Replace this line with your implementation
  end subroutine amount_to_double

  ! Task 6
  function exchange(amount, currency) result(exchanged)
    type(currency_amount), intent(in) :: amount
    character(len=*), intent(in) :: currency
    type(currency_amount) :: exchanged

    exchanged = currency_amount(-1, "") ! Replace this line with your implementation
  end function exchange

end module hyperia_forex
