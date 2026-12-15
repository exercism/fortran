program currency_exchange_test_main
  use TesterMain
  use currency_exchange
  implicit none

  ! Task 1: Estimate the value after an exchange
  call set_task(1)
  call assert_equal(125000.0d0, exchange_money(100000.0d0, 0.8d0), &
                    "exchange_money(100000.0d0, 0.8d0)")
  call assert_equal(70000.0d0, exchange_money(700000.0d0, 10.0d0), &
                    "exchange_money(700000.0d0, 10.0d0)")
  call assert_equal(106.25d0, exchange_money(127.5d0, 1.2d0), &
                    "exchange_money(127.5d0, 1.2d0)")

  ! Task 2: Calculate the money left after an exchange
  call set_task(2)
  call assert_equal(458000.0d0, get_change(463000.0d0, 5000.0d0), &
                    "get_change(463000.0d0, 5000.0d0)")
  call assert_equal(1130.0d0, get_change(1250.0d0, 120.0d0), &
                    "get_change(1250.0d0, 120.0d0)")
  call assert_equal(13620.0d0, get_change(15000.0d0, 1380.0d0), &
                    "get_change(15000.0d0, 1380.0d0)")
  call assert_equal(7.5d0, get_change(127.5d0, 120.0d0), &
                    "get_change(127.5d0, 120.0d0)")
  call assert_equal(0.0d0, get_change(120.0d0, 120.0d0), &
                    "get_change(120.0d0, 120.0d0)")

  ! Task 3: Calculate the value of bills
  call set_task(3)
  call assert_equal(1280000, get_value_of_bills(10000, 128), "get_value_of_bills(10000, 128)")
  call assert_equal(18000, get_value_of_bills(50, 360), "get_value_of_bills(50, 360)")
  call assert_equal(40000, get_value_of_bills(200, 200), "get_value_of_bills(200, 200)")
  call assert_equal(640, get_value_of_bills(5, 128), "get_value_of_bills(5, 128)")

  ! Task 4: Calculate the number of bills
  call set_task(4)
  call assert_equal(3, get_number_of_bills(163270.0d0, 50000), &
                    "get_number_of_bills(163270.0d0, 50000)")
  call assert_equal(54, get_number_of_bills(54361.0d0, 1000), &
                    "get_number_of_bills(54361.0d0, 1000)")
  call assert_equal(25, get_number_of_bills(127.5d0, 5), &
                    "get_number_of_bills(127.5d0, 5)")
  call assert_equal(0, get_number_of_bills(19.99d0, 20), &
                    "get_number_of_bills(19.99d0, 20)")

  ! Task 5: Calculate the leftover after exchanging into bills
  call set_task(5)
  call assert_equal(0.1d0, get_leftover_of_bills(10.1d0, 10), &
                    "get_leftover_of_bills(10.1d0, 10)")
  call assert_equal(1.0d0, get_leftover_of_bills(654321.0d0, 5), &
                    "get_leftover_of_bills(654321.0d0, 5)")
  call assert_equal(1.14d0, get_leftover_of_bills(3.14d0, 2), &
                    "get_leftover_of_bills(3.14d0, 2)")
  call assert_equal(7.5d0, get_leftover_of_bills(127.5d0, 20), &
                    "get_leftover_of_bills(127.5d0, 20)")
  call assert_equal(0.0d0, get_leftover_of_bills(100.0d0, 20), &
                    "get_leftover_of_bills(100.0d0, 20)")

  ! Task 6: Calculate the value after an exchange, with the fee
  call set_task(6)
  call assert_equal(8568, exchangeable_value(100000.0d0, 10.61d0, 10, 1), &
                    "exchangeable_value(100000.0d0, 10.61d0, 10, 1)")
  call assert_equal(1400, exchangeable_value(1500.0d0, 0.84d0, 25, 40), &
                    "exchangeable_value(1500.0d0, 0.84d0, 25, 40)")
  call assert_equal(0, exchangeable_value(470000.0d0, 1050.0d0, 30, 1000), &
                    "exchangeable_value(470000.0d0, 1050.0d0, 30, 1000)")
  call assert_equal(363300, exchangeable_value(425.33d0, 0.0009d0, 30, 700), &
                    "exchangeable_value(425.33d0, 0.0009d0, 30, 700)")
  call assert_equal(80, exchangeable_value(127.25d0, 1.2d0, 10, 20), &
                    "exchangeable_value(127.25d0, 1.2d0, 10, 20)")
  call assert_equal(95, exchangeable_value(127.25d0, 1.2d0, 10, 5), &
                    "exchangeable_value(127.25d0, 1.2d0, 10, 5)")
  call assert_equal(10101010, exchangeable_value(10000000.0d0, 0.9d0, 10, 1), &
                    "exchangeable_value(10000000.0d0, 0.9d0, 10, 1)")

  call test_report()

end program currency_exchange_test_main
