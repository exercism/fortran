module interest_is_interesting
  implicit none

contains

  ! Task 1
  double precision function interest_rate(balance)
    double precision, intent(in) :: balance

    if (balance < 0.0d0) then
      interest_rate = 3.213d0
    else if (balance < 1000.0d0) then
      interest_rate = 0.5d0
    else if (balance < 5000.0d0) then
      interest_rate = 1.621d0
    else
      interest_rate = 2.475d0
    end if
  end function interest_rate

  ! Task 2
  double precision function interest(balance)
    double precision, intent(in) :: balance

    interest = balance * interest_rate(balance) / 100
  end function interest

  ! Task 3
  double precision function annual_balance_update(balance)
    double precision, intent(in) :: balance

    annual_balance_update = balance + interest(balance)
  end function annual_balance_update

  ! Task 4
  double precision function balance_after_years(balance, years)
    double precision, intent(in) :: balance
    integer, intent(in) :: years
    integer :: year

    balance_after_years = balance
    do year = 1, years
      balance_after_years = annual_balance_update(balance_after_years)
    end do
  end function balance_after_years

  ! Task 5
  integer function years_before_desired_balance(balance, target_balance)
    double precision, intent(in) :: balance
    double precision, intent(in) :: target_balance
    double precision :: current_balance

    current_balance = balance
    years_before_desired_balance = 0
    do while (current_balance < target_balance)
      current_balance = annual_balance_update(current_balance)
      years_before_desired_balance = years_before_desired_balance + 1
    end do
  end function years_before_desired_balance

end module interest_is_interesting
