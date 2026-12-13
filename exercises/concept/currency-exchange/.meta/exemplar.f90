module currency_exchange
  implicit none

contains

  ! Task 1
  double precision function exchange_money(budget, exchange_rate)
    double precision, intent(in) :: budget
    double precision, intent(in) :: exchange_rate

    exchange_money = budget / exchange_rate
  end function exchange_money

  ! Task 2
  double precision function get_change(budget, exchanging_value)
    double precision, intent(in) :: budget
    double precision, intent(in) :: exchanging_value

    get_change = budget - exchanging_value
  end function get_change

  ! Task 3
  integer function get_value_of_bills(denomination, number_of_bills)
    integer, intent(in) :: denomination
    integer, intent(in) :: number_of_bills

    get_value_of_bills = denomination * number_of_bills
  end function get_value_of_bills

  ! Task 4
  integer function get_number_of_bills(amount, denomination)
    double precision, intent(in) :: amount
    integer, intent(in) :: denomination

    get_number_of_bills = floor(amount / denomination)
  end function get_number_of_bills

  ! Task 5
  double precision function get_leftover_of_bills(amount, denomination)
    double precision, intent(in) :: amount
    integer, intent(in) :: denomination

    get_leftover_of_bills = mod(amount, dble(denomination))
  end function get_leftover_of_bills

  ! Task 6
  integer function exchangeable_value(budget, exchange_rate, spread, denomination)
    double precision, intent(in) :: budget
    double precision, intent(in) :: exchange_rate
    integer, intent(in) :: spread
    integer, intent(in) :: denomination
    double precision :: rate_with_fee
    double precision :: exchanged
    integer :: number_of_bills

    rate_with_fee = exchange_rate * (1 + spread / 100.0d0)
    exchanged = exchange_money(budget, rate_with_fee)
    number_of_bills = get_number_of_bills(exchanged, denomination)
    exchangeable_value = get_value_of_bills(denomination, number_of_bills)
  end function exchangeable_value

end module currency_exchange
