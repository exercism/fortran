program hyperinflation_hits_hyperia_test_main
  use, intrinsic :: iso_fortran_env, only: int64, real32
  use TesterMain
  use hyperinflation_hits_hyperia
  implicit none

  integer :: test_power = 127

  ! Task 1: Print bank note denominations
  call set_task(1)
  call assert_equal("10000000", display_denomination(10000_int64, 1000_int64), &
    "10000 times 1000")
  call assert_equal("*** Too Big ***", display_denomination(4611686018427387903_int64, 10000_int64), &
    "half of huge times 10000 is too big")
  call assert_equal("10000000000", display_denomination(100000_int64, 100000_int64), &
    "too big for a default integer, not for an int64")
  call assert_equal("9223372036854775807", display_denomination(9223372036854775807_int64, 1_int64), &
    "huge times 1 just fits")
  call assert_equal("9223372036854775806", display_denomination(4611686018427387903_int64, 2_int64), &
    "half of huge times 2 fits")
  call assert_equal("*** Too Big ***", display_denomination(4611686018427387903_int64, 3_int64), &
    "half of huge times 3 is too big")
  call assert_equal("9223372030926249001", display_denomination(3037000499_int64, 3037000499_int64), &
    "3037000499 squared fits")
  call assert_equal("*** Too Big ***", display_denomination(3037000500_int64, 3037000500_int64), &
    "3037000500 squared is too big")
  call assert_equal("*** Too Big ***", display_denomination(4294967296_int64, 4294967297_int64), &
    "too big, though the wrapped-around product is positive")

  ! Task 2: Display GDP for Hyperia
  call set_task(2)
  call assert_equal("5550000.00", display_gdp(555.0_real32, 10000.0_real32), &
    "555 times 10000")
  call assert_equal("*** Too Big ***", display_gdp(huge(1.0_real32) / 2, 10000.0_real32), &
    "half of huge times 10000 is too big")
  call assert_equal("4294967296.00", display_gdp(65536.0_real32, 65536.0_real32), &
    "65536 times 65536")
  call assert_equal("1234550.00", display_gdp(12345.5_real32, 100.0_real32), &
    "12345.5 times 100")
  call assert_equal("1.50", display_gdp(1.5_real32, 1.0_real32), &
    "1.5 times 1")
  call assert_equal("*** Too Big ***", display_gdp(huge(1.0_real32) / 2, 2.5_real32), &
    "half of huge times 2.5 is too big")

  ! Task 3: Choose a kind for salaries
  call set_task(3)
  call assert_equal(.true., precision(1.0_salary_kind) >= 15, &
    "salary_kind has at least 15 significant digits")
  call assert_equal(.true., range(1.0_salary_kind) >= 307, &
    "salary_kind has an exponent range of at least 307")

  ! Task 4: Display the Chief Economist's salary
  call set_task(4)
  call assert_equal("5550000000.00", display_chief_economist_salary(555000.0_salary_kind, 10000.0_salary_kind), &
    "555000 times 10000")
  call assert_equal("*** Much Too Big ***", display_chief_economist_salary(555000.0_salary_kind, huge(1.0_salary_kind) / 2), &
    "555000 times half of huge is much too big")
  call assert_equal("12345678925.00", display_chief_economist_salary(123456789.25_salary_kind, 100.0_salary_kind), &
    "123456789.25 times 100")
  call assert_equal("9007199254740500.00", display_chief_economist_salary(9007199254740.5_salary_kind, 1000.0_salary_kind), &
    "9007199254740.5 times 1000 keeps every digit")
  call assert_equal("3.00", display_chief_economist_salary(1.5_salary_kind, 2.0_salary_kind), &
    "1.5 times 2")
  call assert_equal("*** Much Too Big ***", display_chief_economist_salary(huge(1.0_salary_kind) / 1000, 2000.0_salary_kind), &
    "huge over 1000, times 2000, is much too big")

  ! The longest amounts, last, since a buffer that is too short stops the program
  call set_task(2)
  call assert_equal("170141183460469231731687303715884105728.00", display_gdp(2.0_real32**test_power, 1.0_real32), &
    "an amount with 39 digits before the decimal point")
  call set_task(4)
  test_power = 1023
  call assert_equal(311, len(display_chief_economist_salary(2.0_salary_kind**test_power, 1.0_salary_kind)), &
    "an amount with 308 digits before the decimal point has 311 characters")

  call test_report()

end program hyperinflation_hits_hyperia_test_main
