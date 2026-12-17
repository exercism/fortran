# Instructions

The country of Hyperia has its problems.
In particular, inflation is out of control.
You have been flown in to take up a contract at the central bank.

Every amount in this exercise is at least 1.

The file `hyperinflation_hits_hyperia.f90` already declares all three functions, but each one returns an empty string.
It also declares the constant `salary_kind`, which task 3 asks you to change.

## 1. Print bank note denominations

To simplify administration, the central bank has split each denomination into two parts: a *base*, which changes rarely, and a *multiplier*, which is the same for every denomination, and can change yearly, weekly or even daily.
The denomination printed on a bank note is the base times the multiplier.

When the system was introduced, the smallest bank note was already worth 10,000,000:

| Base    | Multiplier | Denomination |
| ------- | ---------- | ------------ |
| 10,000  | 1,000      | 10,000,000   |
| 50,000  | 1,000      | 50,000,000   |
| 100,000 | 1,000      | 100,000,000  |

Things have got much worse since then.

Complete the `display_denomination` function, which takes the base and the multiplier, both `integer(int64)`, and returns their product as a string, written with no blanks and no separators.
If the product is too big for an `integer(int64)`, it returns `"*** Too Big ***"` instead.

```fortran
display_denomination(10000_int64, 1000_int64)
! => "10000000"
display_denomination(4611686018427387903_int64, 10000_int64)
! => "*** Too Big ***"
```

## 2. Display GDP for Hyperia

The central bank records the country's GDP in the same way, as a base and a multiplier, but as `real(real32)` numbers.

Complete the `display_gdp` function, which takes the base and the multiplier, both `real(real32)`, and returns their product as a string, written with two digits after the decimal point, and no blanks.
The product can have up to 39 digits before the decimal point.
If the product is too big for a `real(real32)`, it returns `"*** Too Big ***"` instead.

```fortran
display_gdp(555.0_real32, 10000.0_real32)
! => "5550000.00"
display_gdp(huge(1.0_real32) / 2, 10000.0_real32)
! => "*** Too Big ***"
```

## 3. Choose a kind for salaries

Your boss wants to be sure that payroll will have no problems.
A `real32` keeps only about 7 significant digits, which is not enough for salaries in Hyperia.

The named constant `salary_kind`, at the top of the module, is the kind of every salary.
Change its value to the kind of a real with at least 15 significant digits, and a decimal exponent range of at least 307.

```fortran
precision(1.0_salary_kind)
! => 15, or more
```

## 4. Display the Chief Economist's salary

Complete the `display_chief_economist_salary` function, which takes a salary in base units and the multiplier, both `real(salary_kind)`, and returns their product as a string, written with two digits after the decimal point, and no blanks.
The product can have up to 309 digits before the decimal point.
If the product is too big for a `real(salary_kind)`, it returns `"*** Much Too Big ***"` instead.

```fortran
display_chief_economist_salary(555000.0_salary_kind, 10000.0_salary_kind)
! => "5550000000.00"
display_chief_economist_salary(555000.0_salary_kind, huge(1.0_salary_kind) / 2)
! => "*** Much Too Big ***"
```
