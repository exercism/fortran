module interest_is_interesting
  implicit none

contains

  ! Task 1
  double precision function interest_rate(balance)
    double precision, intent(in) :: balance

    interest_rate = -1.0d0 ! Replace this line with your implementation
  end function interest_rate

  ! Task 2
  double precision function interest(balance)
    double precision, intent(in) :: balance

    interest = -1.0d0 ! Replace this line with your implementation
  end function interest

  ! Task 3
  double precision function annual_balance_update(balance)
    double precision, intent(in) :: balance

    annual_balance_update = -1.0d0 ! Replace this line with your implementation
  end function annual_balance_update

  ! Task 4
  double precision function balance_after_years(balance, years)
    double precision, intent(in) :: balance
    integer, intent(in) :: years

    balance_after_years = -1.0d0 ! Replace this line with your implementation
  end function balance_after_years

  ! Task 5
  integer function years_before_desired_balance(balance, target_balance)
    double precision, intent(in) :: balance
    double precision, intent(in) :: target_balance

    years_before_desired_balance = -1 ! Replace this line with your implementation
  end function years_before_desired_balance

end module interest_is_interesting
