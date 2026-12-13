# Instructions

In this exercise you will write code to analyze the production of an assembly line in a car factory.
The assembly line's speed is an `integer` from `0` (off) to `10` (maximum).

At its lowest speed, `1`, the line produces `221` cars each hour.
The production increases linearly with the speed: at speed `4`, it produces `4 * 221 = 884` cars each hour.
However, higher speeds make it more likely that a car is faulty, and faulty cars have to be thrown away.

The file `cars_assemble.f90` already declares all three functions, but each one returns `-1` or `-1.0d0`.
Replace each placeholder with your own code.
Each function takes one `integer` argument, `speed`, the speed of the assembly line.

## 1. Calculate the success rate

Complete the `success_rate` function.
It returns the fraction of cars produced without faults at the given speed, as a `double precision`:

- `0`: `0.0d0`, since the line is off;
- `1` to `4`: `1.0d0`, which is 100%;
- `5` to `8`: `0.9d0`, which is 90%;
- `9`: `0.8d0`, which is 80%;
- `10`: `0.77d0`, which is 77%.

```fortran
success_rate(10)
! => 0.77d0
```

## 2. Calculate the production rate per hour

Complete the `production_rate_per_hour` function.
It returns the number of cars produced without faults each hour at the given speed, as a `double precision`.

```fortran
production_rate_per_hour(6)
! => 1193.4d0
```

## 3. Calculate the number of working cars produced per minute

Complete the `working_items_per_minute` function.
It returns the number of cars produced without faults each minute at the given speed, as an `integer`.
Count only complete cars, and leave out any part of a car.

```fortran
working_items_per_minute(6)
! => 19
```
