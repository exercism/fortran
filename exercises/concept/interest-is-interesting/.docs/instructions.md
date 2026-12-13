# Instructions

In this exercise you will work with savings accounts.
Each year, the balance of a savings account is updated with interest.
The interest rate that your bank gives you depends on the balance, the amount of money in your account:

- 3.213% for a negative balance, which makes the balance more negative;
- 0.5% for a balance of `0` or more, and less than `1000` dollars;
- 1.621% for a balance of `1000` or more, and less than `5000` dollars;
- 2.475% for a balance of `5000` dollars or more.

The file `interest_is_interesting.f90` already declares all five functions, but each one returns `-1` or `-1.0d0`.
Replace each placeholder with your own code.

## 1. Calculate the interest rate

Complete the `interest_rate` function, which takes one `double precision` argument, `balance`.
It returns the interest rate for that balance, as a percentage, in a `double precision`.

```fortran
interest_rate(200.75d0)
! => 0.5d0
```

## 2. Calculate the interest

Complete the `interest` function, which takes one `double precision` argument, `balance`.
It returns the interest for one year on that balance, at the rate from task 1, as a `double precision`.

```fortran
interest(200.75d0)
! => 1.00375d0
```

## 3. Calculate the annual balance update

Complete the `annual_balance_update` function, which takes one `double precision` argument, `balance`.
It returns the balance after one year, with the interest added, as a `double precision`.

```fortran
annual_balance_update(200.75d0)
! => 201.75375d0
```

## 4. Calculate the balance after some years

Complete the `balance_after_years` function, which takes two arguments:

1. `balance`: the balance at the start, as a `double precision`;
2. `years`: the number of years, as an `integer` of `0` or more.

It returns the balance after that many years, as a `double precision`.
The interest is *compound*: each year's interest is added to the balance, so the next year's interest is worked out on the new balance, at the rate for the new balance.

```fortran
balance_after_years(200.75d0, 3)
! => 203.77633134375d0
```

## 5. Calculate the years before reaching the desired balance

Complete the `years_before_desired_balance` function, which takes two `double precision` arguments:

1. `balance`: the balance at the start, which is greater than `0`;
2. `target_balance`: the balance you want to reach.

It returns the smallest number of whole years after which the balance is at least `target_balance`, as an `integer`.
If the balance is already at least `target_balance`, it returns `0`.

```fortran
years_before_desired_balance(200.75d0, 214.88d0)
! => 14
```
