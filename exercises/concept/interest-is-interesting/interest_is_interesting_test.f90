program interest_is_interesting_test_main
  use TesterMain
  use interest_is_interesting
  implicit none

  ! Task 1: Calculate the interest rate
  call set_task(1)
  call assert_equal(0.5d0, interest_rate(0.0d0), &
                    "interest_rate(0.0d0)")
  call assert_equal(0.5d0, interest_rate(0.000001d0), &
                    "interest_rate(0.000001d0)")
  call assert_equal(0.5d0, interest_rate(200.75d0), &
                    "interest_rate(200.75d0)")
  call assert_equal(0.5d0, interest_rate(999.9999d0), &
                    "interest_rate(999.9999d0)")
  call assert_equal(1.621d0, interest_rate(1000.0d0), &
                    "interest_rate(1000.0d0)")
  call assert_equal(1.621d0, interest_rate(1000.0001d0), &
                    "interest_rate(1000.0001d0)")
  call assert_equal(1.621d0, interest_rate(4999.999d0), &
                    "interest_rate(4999.999d0)")
  call assert_equal(2.475d0, interest_rate(5000.0d0), &
                    "interest_rate(5000.0d0)")
  call assert_equal(2.475d0, interest_rate(5000.0001d0), &
                    "interest_rate(5000.0001d0)")
  call assert_equal(2.475d0, interest_rate(5639998.742909d0), &
                    "interest_rate(5639998.742909d0)")
  call assert_equal(3.213d0, interest_rate(-0.000001d0), &
                    "interest_rate(-0.000001d0)")
  call assert_equal(3.213d0, interest_rate(-0.123d0), &
                    "interest_rate(-0.123d0)")
  call assert_equal(3.213d0, interest_rate(-300.0d0), &
                    "interest_rate(-300.0d0)")
  call assert_equal(3.213d0, interest_rate(-152964.231d0), &
                    "interest_rate(-152964.231d0)")

  ! Task 2: Calculate the interest
  call set_task(2)
  call assert_equal(1.00375d0, interest(200.75d0), &
                    "interest(200.75d0)")
  call assert_equal(-321.3d0, interest(-10000.0d0), &
                    "interest(-10000.0d0)")
  call assert_equal(2.77775d0, interest(555.55d0), &
                    "interest(555.55d0)")
  call assert_equal(81.0498379d0, interest(4999.99d0), &
                    "interest(4999.99d0)")
  call assert_equal(856.3698d0, interest(34600.8d0), &
                    "interest(34600.8d0)")

  ! Task 3: Calculate the annual balance update
  call set_task(3)
  call assert_equal(201.75375d0, annual_balance_update(200.75d0), &
                    "annual_balance_update(200.75d0)")
  call assert_equal(0.0d0, annual_balance_update(0.0d0), &
                    "annual_balance_update(0.0d0)")
  call assert_equal(0.000001005d0, annual_balance_update(0.000001d0), &
                    "annual_balance_update(0.000001d0)")
  call assert_equal(1016.21d0, annual_balance_update(1000.0d0), &
                    "annual_balance_update(1000.0d0)")
  call assert_equal(1016.210101621d0, annual_balance_update(1000.0001d0), &
                    "annual_balance_update(1000.0001d0)")
  call assert_equal(-0.12695199d0, annual_balance_update(-0.123d0), &
                    "annual_balance_update(-0.123d0)")
  call assert_equal(-157878.97174203d0, annual_balance_update(-152964.231d0), &
                    "annual_balance_update(-152964.231d0)")

  ! Task 4: Calculate the balance after some years
  call set_task(4)
  call assert_equal(200.75d0, balance_after_years(200.75d0, 0), &
                    "balance_after_years(200.75d0, 0)")
  call assert_equal(201.75375d0, balance_after_years(200.75d0, 1), &
                    "balance_after_years(200.75d0, 1)")
  call assert_equal(203.77633134375d0, balance_after_years(200.75d0, 3), &
                    "balance_after_years(200.75d0, 3)")
  call assert_equal(1174.4502985601198d0, balance_after_years(1000.0d0, 10), &
                    "balance_after_years(1000.0d0, 10)")
  call assert_equal(5154.737927624999d0, balance_after_years(4950.0d0, 2), &
                    "balance_after_years(4950.0d0, 2)")
  call assert_equal(-117.13104216849122d0, balance_after_years(-100.0d0, 5), &
                    "balance_after_years(-100.0d0, 5)")

  ! Task 5: Calculate the years before reaching the desired balance
  call set_task(5)
  call assert_equal(14, years_before_desired_balance(200.75d0, 214.88d0), &
                    "years_before_desired_balance(200.75d0, 214.88d0)")
  call assert_equal(47, years_before_desired_balance(100.0d0, 125.8d0), &
                    "years_before_desired_balance(100.0d0, 125.8d0)")
  call assert_equal(6, years_before_desired_balance(1000.0d0, 1100.0d0), &
                    "years_before_desired_balance(1000.0d0, 1100.0d0)")
  call assert_equal(5, years_before_desired_balance(8080.8d0, 9090.9d0), &
                    "years_before_desired_balance(8080.8d0, 9090.9d0)")
  call assert_equal(85, years_before_desired_balance(2345.67d0, 12345.6789d0), &
                    "years_before_desired_balance(2345.67d0, 12345.6789d0)")
  call assert_equal(0, years_before_desired_balance(1000.0d0, 1000.0d0), &
                    "years_before_desired_balance(1000.0d0, 1000.0d0)")
  call assert_equal(0, years_before_desired_balance(1200.0d0, 1000.0d0), &
                    "years_before_desired_balance(1200.0d0, 1000.0d0)")

  call test_report()

end program interest_is_interesting_test_main
