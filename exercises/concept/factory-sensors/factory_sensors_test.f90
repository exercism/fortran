program factory_sensors_test_main
  use TesterMain
  use factory_sensors
  implicit none

  integer :: test_status
  character(len=:), allocatable :: test_message

  ! Task 1: Check the humidity level of the room
  call set_task(1)
  call humidity_check(60, test_status)
  call assert_equal(check_passed, test_status, "humidity 60 passes")

  call humidity_check(70, test_status)
  call assert_equal(check_passed, test_status, "humidity 70 passes")

  call humidity_check(71, test_status)
  call assert_equal(humidity_too_high, test_status, "humidity 71 is too high")

  call humidity_check(100, test_status)
  call assert_equal(humidity_too_high, test_status, "humidity 100 is too high")

  ! Task 2: Check for overheating
  call set_task(2)
  call temperature_check(450, test_status)
  call assert_equal(check_passed, test_status, "temperature 450 passes")

  call temperature_check(500, test_status)
  call assert_equal(check_passed, test_status, "temperature 500 passes")

  call temperature_check(501, test_status)
  call assert_equal(overheating, test_status, "temperature 501 is overheating")

  call temperature_check(-273, test_status)
  call assert_equal(check_passed, test_status, "temperature -273 passes")

  call temperature_check(-274, test_status)
  call assert_equal(sensor_broken, test_status, "temperature -274 means a broken sensor")

  call temperature_check(-1000, test_status)
  call assert_equal(sensor_broken, test_status, "temperature -1000 means a broken sensor")

  ! Task 3: Describe a status
  call set_task(3)
  call assert_equal("check passed", status_message(check_passed), "status_message(check_passed)")
  call assert_equal("humidity too high", status_message(humidity_too_high), &
                    "status_message(humidity_too_high)")
  call assert_equal("sensor broken", status_message(sensor_broken), "status_message(sensor_broken)")
  call assert_equal("overheating", status_message(overheating), "status_message(overheating)")
  call assert_equal("machine failure", status_message(machine_failure), "status_message(machine_failure)")
  call assert_equal("unknown status", status_message(99), "status_message(99)")
  call assert_equal("unknown status", status_message(-1), "status_message(-1)")
  call assert_equal(11, len(status_message(overheating)), "len(status_message(overheating))")

  ! Task 4: Monitor the machine
  call set_task(4)
  call machine_monitor(42, 450, test_status, test_message)
  call assert_equal(check_passed, test_status, "machine_monitor(42, 450): status")
  call assert_equal(0, len(test_message), "machine_monitor(42, 450): an empty message")

  call machine_monitor(42, 550, test_status, test_message)
  call assert_equal(machine_failure, test_status, "machine_monitor(42, 550): status")
  call assert_equal("overheating", test_message, "machine_monitor(42, 550): message")

  call machine_monitor(82, 450, test_status, test_message)
  call assert_equal(machine_failure, test_status, "machine_monitor(82, 450): status")
  call assert_equal("humidity too high", test_message, "machine_monitor(82, 450): message")

  call machine_monitor(82, 521, test_status, test_message)
  call assert_equal(machine_failure, test_status, "machine_monitor(82, 521): status")
  call assert_equal("humidity too high; overheating", test_message, "machine_monitor(82, 521): message")

  call machine_monitor(42, -300, test_status, test_message)
  call assert_equal(machine_failure, test_status, "machine_monitor(42, -300): status")
  call assert_equal("sensor broken", test_message, "machine_monitor(42, -300): message")

  call machine_monitor(90, -300, test_status, test_message)
  call assert_equal(machine_failure, test_status, "machine_monitor(90, -300): status")
  call assert_equal("humidity too high; sensor broken", test_message, "machine_monitor(90, -300): message")
  call assert_equal(32, len(test_message), "machine_monitor(90, -300): length of the message")

  call test_report()

end program factory_sensors_test_main
