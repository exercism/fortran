# Instructions

Lilly the alien has made a lot of lasagna with your help.
To thank you, Lilly wants to share the leftovers with you.
But first, Lilly has some ideas for making the lasagna functions easier to use.

In this exercise you will write three functions and one subroutine, to help Lilly with the cooking and with sharing the leftovers.
The file `lillys_lasagna_leftovers.f90` already declares them all, with their arguments.
Replace each placeholder with your own code.

Some of the arguments are optional, and the tests call your procedures both with and without them.
Before you use an optional argument, always check that it is present: using one that is absent usually crashes the program, and then no test results are reported at all.

## 1. Allow changing the preparation time

Lilly's family always took 19 minutes to prepare each layer, but other cooks are faster or slower.

Complete the `preparation_time` function.
It takes `num_layers`, an `integer`, and an optional `integer`, `minutes_per_layer`.
It returns the total preparation time in minutes, using 19 minutes per layer if `minutes_per_layer` is not given:

```fortran
preparation_time(10, 15)   ! => 150
preparation_time(10)       ! => 190
```

## 2. Allow changing the time in the oven

Lilly's family always cooked their lasagna for 337 minutes, but other aliens like their lasagna cooked for longer or shorter times.

Complete the `remaining_minutes_in_oven` function.
It takes an optional string, `cooking_style`, and returns the minutes in the oven as an `integer`:

| `cooking_style`         | Minutes in the oven |
| ----------------------- | ------------------- |
| `"very short"`          | 137                 |
| `"shorter"`             | 237                 |
| `"normal"`, or no style | 337                 |
| `"longer"`              | 437                 |
| `"very long"`           | 537                 |

```fortran
remaining_minutes_in_oven("shorter")   ! => 237
remaining_minutes_in_oven()            ! => 337
```

## 3. Split the leftovers

Now there is a lot of lasagna left over!
You and Lilly each go to look for containers in your cupboards, and you write down each number as soon as you know it, in whatever order it comes.

Complete the `split_leftovers` function.
It takes the `weight` of the leftovers, and two optional arguments, `human` and `alien`: the number of containers that you and Lilly found.
All three are `integer`.
It returns the weight of leftovers that do not fit into the containers: the weight minus the number of containers.
There are never more containers than leftovers.

If you or Lilly did not say how many containers you found, assume 10.

```fortran
split_leftovers(weight=20, human=10, alien=5)   ! => 5
split_leftovers(alien=12, weight=20, human=4)   ! => 4
split_leftovers(20, human=5)                    ! => 5
split_leftovers(20)                             ! => 0
```

## 4. Share the leftovers

Some friends drop by, and everyone wants a fair share of the leftovers.

Complete the `share_leftovers` subroutine.
It takes the `weight` of the leftovers in grams and the number of `people`, both `integer`, and passes back two results:

- `portion`, an `integer`: the grams each person gets, the same for everyone;
- `remainder`, an optional `integer`: the grams left over after everyone has their portion.

Set `remainder` only if the caller gives it.

```fortran
integer :: portion, remainder

call share_leftovers(1000, 3, portion, remainder)
! portion => 333
! remainder => 1

call share_leftovers(750, 4, portion)
! portion => 187
```
