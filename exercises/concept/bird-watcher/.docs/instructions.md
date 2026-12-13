# Instructions

You are an avid bird watcher, who keeps track of how many birds have visited your garden each day.

The counts are an `integer` array argument, `birds_per_day(:)`, ordered by day: the first element is the count for the oldest day, and the last element is today's count.
There is always at least one day.

The file `bird_watcher.f90` already declares all seven functions, but each one returns `-1`, `.false.`, or an array filled with `-1` or `-1.0d0`.
Replace each placeholder with your own code.

Try to solve each task without a loop, using the whole-array operations and functions from the introduction.

## 1. Check how many birds visited today

Complete the `today` function, which takes `birds_per_day` and returns today's count:

```fortran
today([2, 5, 0, 7, 4, 1])
! => 1
```

## 2. Increment today's count

Complete the `increment_todays_count` function, which takes `birds_per_day`.
It returns a new array of counts, the same as `birds_per_day`, except that today's count is 1 more:

```fortran
increment_todays_count([2, 5, 0, 7, 4, 1])
! => [2, 5, 0, 7, 4, 2]
```

## 3. Check if there was a day with no visiting birds

Complete the `has_day_without_birds` function, which takes `birds_per_day`.
It returns `.true.` if no birds visited on at least one day, and `.false.` otherwise:

```fortran
has_day_without_birds([2, 5, 0, 7, 4, 1])
! => .true.
```

## 4. Calculate the number of visiting birds for the first number of days

Complete the `count_for_first_days` function, which takes `birds_per_day` and `num_days`, an `integer`.
It returns the total number of birds that visited on the first `num_days` days.
`num_days` is at least 1, and at most the number of days.

```fortran
count_for_first_days([2, 5, 0, 7, 4, 1], 4)
! => 14
```

## 5. Calculate the number of busy days

Some days are busier than others.
A busy day is one when five or more birds visited your garden.
Complete the `busy_days` function, which takes `birds_per_day` and returns the number of busy days:

```fortran
busy_days([2, 5, 0, 7, 4, 1])
! => 2
```

## 6. Find the busiest day

Complete the `busiest_day` function, which takes `birds_per_day`.
It returns the position of the day when the most birds visited.
If several days share the highest count, it returns the earliest of them.

```fortran
busiest_day([2, 5, 0, 7, 4, 1])
! => 4
```

## 7. Calculate averages by day of the week

You decide to keep counts for several weeks.
Each week's counts are an array of 7 integers, from Monday as the first element to Sunday as the last.

Complete the `average_per_day` function, which takes two weeks of counts, `week1` and `week2`.
It returns a `double precision` array of 7 elements: for each day of the week, the average of its counts in the two weeks.

```fortran
average_per_day([7, 2, 9, 1, 3, 0, 10], [2, 6, 4, 1, 3, 8, 9])
! => [4.5d0, 4.0d0, 6.5d0, 1.0d0, 3.0d0, 4.0d0, 9.5d0]
```
