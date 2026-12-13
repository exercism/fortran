module factory_sensors
  implicit none

  integer, parameter :: check_passed = 0
  integer, parameter :: humidity_too_high = 1
  integer, parameter :: sensor_broken = 2
  integer, parameter :: overheating = 3
  integer, parameter :: machine_failure = 4

contains

  ! Task 1
  subroutine humidity_check(humidity, status)
    integer, intent(in) :: humidity
    integer, intent(out) :: status

    status = -1 ! Replace this line with your implementation
  end subroutine humidity_check

  ! Task 2
  subroutine temperature_check(temperature, status)
    integer, intent(in) :: temperature
    integer, intent(out) :: status

    status = -1 ! Replace this line with your implementation
  end subroutine temperature_check

  ! Task 3
  function status_message(status) result(message)
    integer, intent(in) :: status
    character(len=:), allocatable :: message

    message = "#" ! Replace this line with your implementation
  end function status_message

  ! Task 4
  subroutine machine_monitor(humidity, temperature, status, message)
    integer, intent(in) :: humidity
    integer, intent(in) :: temperature
    integer, intent(out) :: status
    character(len=:), allocatable, intent(out) :: message

    ! Replace these two lines with your implementation
    status = -1
    message = "#"
  end subroutine machine_monitor

end module factory_sensors
