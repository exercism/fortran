# Instructions

In this exercise you are going to write some code to help you cook a brilliant lasagna from your favorite cooking book.

You have four tasks, all related to the time spent cooking the lasagna.
The file `lasagna.f90` already declares everything you need, so that it compiles, but every value is `-1`.
Replace each `-1` with your own code.

## 1. Set the expected bake time

Correct the value of `expected_bake_time`, an integer constant holding the number of minutes the lasagna should bake in the oven.

According to the cooking book, lasagna needs to be in the oven for a total of 60 minutes.

```fortran
expected_bake_time
! => 60
```

## 2. Calculate the preparation time in minutes

Complete the `preparation_time` function, which takes the number of layers you added to the lasagna, as an integer.
It returns, as an integer, how many minutes you spent preparing the lasagna.
Each layer takes 2 minutes to prepare.

```fortran
preparation_time(4)
! => 8
```

## 3. Calculate the remaining oven time in minutes

Complete the `remaining_time` function, which takes the number of minutes the lasagna has already been in the oven, as an integer.
It returns, as an integer, how many more minutes the lasagna still needs.

```fortran
remaining_time(50)
! => 10
```

## 4. Calculate the total working time in minutes

Complete the `total_working_time` function, which takes two integer arguments: the number of layers you added to the lasagna, and the number of minutes the lasagna has been in the oven.
It returns, as an integer, the total number of minutes you have spent cooking: the preparation time plus the time in the oven so far.

```fortran
total_working_time(3, 20)
! => 26
```
