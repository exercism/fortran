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

    if (humidity > 70) then
      status = humidity_too_high
    else
      status = check_passed
    end if
  end subroutine humidity_check

  ! Task 2
  subroutine temperature_check(temperature, status)
    integer, intent(in) :: temperature
    integer, intent(out) :: status

    if (temperature < -273) then
      status = sensor_broken
    else if (temperature > 500) then
      status = overheating
    else
      status = check_passed
    end if
  end subroutine temperature_check

  ! Task 3
  function status_message(status) result(message)
    integer, intent(in) :: status
    character(len=:), allocatable :: message

    if (status == check_passed) then
      message = "check passed"
    else if (status == humidity_too_high) then
      message = "humidity too high"
    else if (status == sensor_broken) then
      message = "sensor broken"
    else if (status == overheating) then
      message = "overheating"
    else if (status == machine_failure) then
      message = "machine failure"
    else
      message = "unknown status"
    end if
  end function status_message

  ! Task 4
  subroutine machine_monitor(humidity, temperature, status, message)
    integer, intent(in) :: humidity
    integer, intent(in) :: temperature
    integer, intent(out) :: status
    character(len=:), allocatable, intent(out) :: message
    integer :: humidity_status, temperature_status

    call humidity_check(humidity, humidity_status)
    call temperature_check(temperature, temperature_status)

    message = ""
    if (humidity_status /= check_passed) then
      message = status_message(humidity_status)
    end if
    if (temperature_status /= check_passed) then
      if (len(message) > 0) message = message // "; "
      message = message // status_message(temperature_status)
    end if

    if (humidity_status == check_passed .and. temperature_status == check_passed) then
      status = check_passed
    else
      status = machine_failure
    end if
  end subroutine machine_monitor

end module factory_sensors
