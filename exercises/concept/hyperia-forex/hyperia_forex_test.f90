program hyperia_forex_test_main
  use TesterMain
  use hyperia_forex
  implicit none

  type(currency_amount) :: test_amount
  double precision :: test_value

  ! Task 1: Test currency amounts for equality
  call set_task(1)
  call assert_equal(.true., currency_amount(5500, "HD") == currency_amount(5500, "HD"), &
    "amounts with the same cents and currency are equal")
  call assert_equal(.false., currency_amount(5500, "HD") == currency_amount(5000, "HD"), &
    "amounts with different cents are not equal")
  call assert_equal(.false., currency_amount(5500, "HD") == currency_amount(5500, "USD"), &
    "amounts in different currencies are not equal")
  call assert_equal(.false., currency_amount(5500, "HD") /= currency_amount(5500, "HD"), &
    "equal amounts do not differ")
  call assert_equal(.true., currency_amount(5500, "HD") /= currency_amount(5000, "HD"), &
    "amounts with different cents differ")
  call assert_equal(.true., currency_amount(5500, "HD") /= currency_amount(5500, "USD"), &
    "amounts in different currencies differ")

  ! Task 2: Compare currency amounts
  call set_task(2)
  call assert_equal(.true., currency_amount(5500, "HD") > currency_amount(5000, "HD"), &
    "55.00 HD is greater than 50.00 HD")
  call assert_equal(.false., currency_amount(5500, "HD") < currency_amount(5000, "HD"), &
    "55.00 HD is not less than 50.00 HD")
  call assert_equal(.true., currency_amount(5000, "HD") < currency_amount(5500, "HD"), &
    "50.00 HD is less than 55.00 HD")
  call assert_equal(.false., currency_amount(5000, "HD") > currency_amount(5500, "HD"), &
    "50.00 HD is not greater than 55.00 HD")
  call assert_equal(.false., currency_amount(5500, "HD") < currency_amount(5500, "HD"), &
    "an amount is not less than an equal amount")
  call assert_equal(.false., currency_amount(5500, "HD") > currency_amount(5500, "HD"), &
    "an amount is not greater than an equal amount")
  call assert_equal(.false., currency_amount(5500, "USD") > currency_amount(5000, "HD"), &
    "an amount is not greater than one in another currency")
  call assert_equal(.false., currency_amount(5000, "USD") < currency_amount(5500, "HD"), &
    "an amount is not less than one in another currency")

  ! Task 3: Add and subtract currency amounts
  call set_task(3)
  test_amount = currency_amount(5500, "HD") + currency_amount(10000, "HD")
  call assert_equal(15500, test_amount%cents, "55.00 HD + 100.00 HD has 15500 cents")
  call assert_equal("HD", test_amount%currency, "55.00 HD + 100.00 HD is in HD")
  test_amount = currency_amount(10, "USD") + currency_amount(25, "USD")
  call assert_equal(35, test_amount%cents, "0.10 USD + 0.25 USD has 35 cents")
  call assert_equal("USD", test_amount%currency, "0.10 USD + 0.25 USD is in USD")
  test_amount = currency_amount(10000, "HD") - currency_amount(5500, "HD")
  call assert_equal(4500, test_amount%cents, "100.00 HD - 55.00 HD has 4500 cents")
  call assert_equal("HD", test_amount%currency, "100.00 HD - 55.00 HD is in HD")
  test_amount = currency_amount(5500, "USD") - currency_amount(10000, "USD")
  call assert_equal(-4500, test_amount%cents, "55.00 USD - 100.00 USD has -4500 cents")
  call assert_equal("USD", test_amount%currency, "55.00 USD - 100.00 USD is in USD")

  ! Task 4: Multiply currency amounts
  call set_task(4)
  test_amount = currency_amount(1000, "HD") * 2d0
  call assert_equal(2000, test_amount%cents, "10.00 HD * 2 has 2000 cents")
  call assert_equal("HD", test_amount%currency, "10.00 HD * 2 is in HD")
  test_amount = 2d0 * currency_amount(1000, "USD")
  call assert_equal(2000, test_amount%cents, "2 * 10.00 USD has 2000 cents")
  call assert_equal("USD", test_amount%currency, "2 * 10.00 USD is in USD")
  test_amount = currency_amount(999, "HD") * 1.1d0
  call assert_equal(1099, test_amount%cents, "9.99 HD * 1.1 rounds to 1099 cents")
  test_amount = 0.5d0 * currency_amount(1001, "HD")
  call assert_equal(501, test_amount%cents, "0.5 * 10.01 HD rounds half a cent up to 501 cents")
  test_amount = currency_amount(-1001, "HD") * 0.5d0
  call assert_equal(-501, test_amount%cents, "-10.01 HD * 0.5 rounds half a cent away from zero to -501 cents")
  test_amount = currency_amount(1000, "USD") * 0.3333d0
  call assert_equal(333, test_amount%cents, "10.00 USD * 0.3333 rounds down to 333 cents")

  ! Task 5: Convert a currency amount to a number
  call set_task(5)
  test_value = currency_amount(5550, "HD")
  call assert_equal(55.5d0, test_value, "55.50 HD converts to 55.5")
  test_value = currency_amount(7, "USD")
  call assert_equal(0.07d0, test_value, "0.07 USD converts to 0.07")
  test_value = currency_amount(-1234, "HD")
  call assert_equal(-12.34d0, test_value, "-12.34 HD converts to -12.34")
  test_value = currency_amount(0, "USD")
  call assert_equal(0d0, test_value, "0.00 USD converts to 0")

  ! Task 6: Exchange currencies
  call set_task(6)
  test_amount = currency_amount(500, "USD") .in. "HD"
  call assert_equal(1000000, test_amount%cents, "5.00 USD is 1000000 cents in HD")
  call assert_equal("HD", test_amount%currency, "5.00 USD exchanged into HD is in HD")
  test_amount = currency_amount(200000, "HD") .in. "USD"
  call assert_equal(100, test_amount%cents, "2000.00 HD is 100 cents in USD")
  call assert_equal("USD", test_amount%currency, "2000.00 HD exchanged into USD is in USD")
  test_amount = currency_amount(3100, "HD") .in. "USD"
  call assert_equal(2, test_amount%cents, "31.00 HD rounds to 2 cents in USD")
  test_amount = currency_amount(2900, "HD") .in. "USD"
  call assert_equal(1, test_amount%cents, "29.00 HD rounds to 1 cent in USD")
  test_amount = currency_amount(1000, "HD") .in. "USD"
  call assert_equal(1, test_amount%cents, "10.00 HD rounds half a cent up to 1 cent in USD")
  test_amount = currency_amount(-3000, "HD") .in. "USD"
  call assert_equal(-2, test_amount%cents, "-30.00 HD rounds half a cent away from zero to -2 cents in USD")
  test_amount = currency_amount(0, "USD") .in. "HD"
  call assert_equal(0, test_amount%cents, "0.00 USD is 0 cents in HD")
  test_amount = currency_amount(1234, "USD") .in. "USD"
  call assert_equal(1234, test_amount%cents, "exchanging into the same currency keeps the cents")
  call assert_equal("USD", test_amount%currency, "exchanging into the same currency keeps it")

  ! Task 7: Check if a price is affordable
  call set_task(7)
  call assert_equal(.true., can_afford(currency_amount(10000, "HD"), currency_amount(5500, "HD")), &
    "a budget of 100.00 HD can afford 55.00 HD")
  call assert_equal(.true., can_afford(currency_amount(5500, "USD"), currency_amount(5500, "USD")), &
    "a budget of 55.00 USD can afford exactly 55.00 USD")
  call assert_equal(.false., can_afford(currency_amount(5500, "HD"), currency_amount(5501, "HD")), &
    "a budget of 55.00 HD cannot afford 55.01 HD")
  call assert_equal(.false., can_afford(currency_amount(10000, "USD"), currency_amount(5500, "HD")), &
    "a budget in USD cannot pay a price in HD")
  call assert_equal(.false., can_afford(currency_amount(5500, "HD"), currency_amount(5500, "USD")), &
    "a budget in HD cannot pay the same number of cents in USD")

  call test_report()

end program hyperia_forex_test_main
