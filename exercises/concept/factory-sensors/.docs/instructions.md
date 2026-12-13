# Instructions

Elena is the new quality manager of a newspaper factory.
She has just arrived, and is reviewing the factory's processes to see what could be improved.
She found that technicians are doing a lot of quality checks by hand.
She sees a good opportunity for automation, and asks you, a freelance developer, to write some software to monitor the machines.

Each check reports its result as a *status*, an `integer`.
The file `factory_sensors.f90` already declares a named constant for each status, which you should use instead of the numbers:

| Constant            | Meaning                                  |
| ------------------- | ---------------------------------------- |
| `check_passed`      | all is well                              |
| `humidity_too_high` | the room is too humid                    |
| `sensor_broken`     | the temperature sensor is broken         |
| `overheating`       | the machine is too hot                   |
| `machine_failure`   | at least one check of a machine failed   |

The file also declares the four procedures, three subroutines and one function; replace each placeholder with your own code.

## 1. Check the humidity level of the room

Your first job is to monitor the humidity of the production room.
A sensor reports the humidity as a whole percentage.

Complete the `humidity_check` subroutine.
It takes the `humidity`, an `integer`, and sets `status`, an `integer`, to `humidity_too_high` if the humidity is over 70%, and to `check_passed` otherwise.

```fortran
integer :: status

call humidity_check(60, status)
! status => check_passed

call humidity_check(100, status)
! status => humidity_too_high
```

## 2. Check for overheating

Next, Elena asks you to monitor the temperature of the machines.
A technician, Greg, tells you that the technicians start to worry about overheating when a machine is hotter than 500°C.

Each machine has a sensor for its temperature, in whole degrees Celsius.
The sensor is very sensitive, and often breaks.
A broken sensor reports a temperature below -273°C, which is impossible, since nothing is colder than absolute zero, -273.15°C.

Complete the `temperature_check` subroutine.
It takes the `temperature`, an `integer`, and sets `status`, an `integer`:

- to `sensor_broken` if the temperature is below -273;
- to `overheating` if the temperature is over 500;
- to `check_passed` otherwise.

```fortran
call temperature_check(-300, status)
! status => sensor_broken

call temperature_check(800, status)
! status => overheating

call temperature_check(500, status)
! status => check_passed
```

## 3. Describe a status

The technicians need words, not numbers.

Complete the `status_message` function.
It takes a `status`, an `integer`, and returns a string that describes it:

| Status              | Message               |
| ------------------- | --------------------- |
| `check_passed`      | `"check passed"`      |
| `humidity_too_high` | `"humidity too high"` |
| `sensor_broken`     | `"sensor broken"`     |
| `overheating`       | `"overheating"`       |
| `machine_failure`   | `"machine failure"`   |
| any other value     | `"unknown status"`    |

The result must not have any blanks at the end.

```fortran
status_message(overheating)
! => "overheating"
```

## 4. Monitor the machine

Finally, write a single procedure that runs both checks on a machine, and reports how it is working.

Complete the `machine_monitor` subroutine.
It takes the `humidity` and the `temperature`, both `integer`, runs both checks, and sets two results:

- `status`, an `integer`: `check_passed` if both checks passed, and `machine_failure` if either of them, or both, failed;
- `message`, a string: empty if both checks passed, and otherwise the message for each failed check, the humidity check first, separated by `"; "`.

```fortran
integer :: status
character(len=:), allocatable :: message

call machine_monitor(42, 450, status, message)
! status => check_passed
! message => ""

call machine_monitor(82, 521, status, message)
! status => machine_failure
! message => "humidity too high; overheating"
```
