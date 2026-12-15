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

  interface assignment(=)
    module procedure amount_to_double
  end interface

  interface operator(.in.)
    module procedure exchange
  end interface

  interface operator(<=)
    module procedure amount_at_most
  end interface

contains

  ! Task 1
  logical function amounts_equal(a, b)
    type(currency_amount), intent(in) :: a
    type(currency_amount), intent(in) :: b

    amounts_equal = a%currency == b%currency .and. a%cents == b%cents
  end function amounts_equal

  logical function amounts_differ(a, b)
    type(currency_amount), intent(in) :: a
    type(currency_amount), intent(in) :: b

    amounts_differ = .not. (a == b)
  end function amounts_differ

  ! Task 2
  logical function amount_less(a, b)
    type(currency_amount), intent(in) :: a
    type(currency_amount), intent(in) :: b

    amount_less = a%currency == b%currency .and. a%cents < b%cents
  end function amount_less

  logical function amount_greater(a, b)
    type(currency_amount), intent(in) :: a
    type(currency_amount), intent(in) :: b

    amount_greater = b < a
  end function amount_greater

  ! Task 3
  function add_amounts(a, b) result(total)
    type(currency_amount), intent(in) :: a
    type(currency_amount), intent(in) :: b
    type(currency_amount) :: total

    total = currency_amount(a%cents + b%cents, a%currency)
  end function add_amounts

  function subtract_amounts(a, b) result(difference)
    type(currency_amount), intent(in) :: a
    type(currency_amount), intent(in) :: b
    type(currency_amount) :: difference

    difference = currency_amount(a%cents - b%cents, a%currency)
  end function subtract_amounts

  ! Task 4
  function multiply_amount(amount, factor) result(scaled)
    type(currency_amount), intent(in) :: amount
    double precision, intent(in) :: factor
    type(currency_amount) :: scaled

    scaled = currency_amount(nint(amount%cents * factor), amount%currency)
  end function multiply_amount

  function multiply_amount_left(factor, amount) result(scaled)
    double precision, intent(in) :: factor
    type(currency_amount), intent(in) :: amount
    type(currency_amount) :: scaled

    scaled = amount * factor
  end function multiply_amount_left

  ! Task 5
  subroutine amount_to_double(converted, amount)
    double precision, intent(out) :: converted
    type(currency_amount), intent(in) :: amount

    converted = amount%cents / 100d0
  end subroutine amount_to_double

  ! Task 6
  function exchange(amount, currency) result(exchanged)
    type(currency_amount), intent(in) :: amount
    character(len=*), intent(in) :: currency
    type(currency_amount) :: exchanged

    if (currency == amount%currency) then
      exchanged = amount
    else if (currency == "HD") then
      exchanged = currency_amount(amount%cents * hd_per_usd, currency)
    else
      ! The only other currency is the US Dollar
      exchanged = currency_amount(nint(amount%cents / dble(hd_per_usd)), currency)
    end if
  end function exchange

  ! Task 7
  logical function amount_at_most(a, b)
    type(currency_amount), intent(in) :: a
    type(currency_amount), intent(in) :: b

    amount_at_most = a < b .or. a == b
  end function amount_at_most

  logical function can_afford(budget, price)
    type(currency_amount), intent(in) :: budget
    type(currency_amount), intent(in) :: price

    can_afford = price <= budget
  end function can_afford

end module hyperia_forex
