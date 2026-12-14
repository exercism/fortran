# Instructions

You have been tempted back to Hyperia, the country with the high inflation, by an eye-watering daily rate.

The Central Bank is about to introduce the US Dollar as a second currency, alongside the Hyperian Dollar, so every accounting system has to handle amounts in more than one currency.
You have been asked to write the type for currency amounts, and its operators.

The file `hyperia_forex.f90` already declares the type, `currency_amount`, with two components:

- `cents`, an `integer`: the amount in cents, so that `5550` is 55.50;
- `currency`, a `character(len=3)`: the currency, either `"HD"` for Hyperian Dollars or `"USD"` for US Dollars.

Since `currency` has a fixed length of 3, `"HD"` is stored as `"HD "`, padded with a blank.
`==` ignores blanks at the end of strings, so `currency == "HD"` still works.

The file also declares every `interface` block, and every procedure with its arguments.
Your job is to write the body of each procedure.

## 1. Test currency amounts for equality

Complete the functions behind `==` and `/=`.
Each takes two `currency_amount` arguments, `a` and `b`, and returns a `logical`:

- `amounts_equal`, for `==`, returns `.true.` if the two amounts have the same cents and the same currency, and `.false.` otherwise;
- `amounts_differ`, for `/=`, returns the opposite.

```fortran
currency_amount(5500, "HD") == currency_amount(5500, "HD")
! => .true.
currency_amount(5500, "HD") == currency_amount(5500, "USD")
! => .false.
currency_amount(5500, "HD") /= currency_amount(5000, "HD")
! => .true.
```

## 2. Compare currency amounts

Complete the functions behind `<` and `>`.
Each takes two `currency_amount` arguments, `a` and `b`, and returns a `logical`:

- `amount_less`, for `<`, returns `.true.` if the first amount is less than the second;
- `amount_greater`, for `>`, returns `.true.` if the first amount is greater than the second.

Amounts in different currencies cannot be compared, so both functions return `.false.` for them.

```fortran
currency_amount(5500, "HD") > currency_amount(5000, "HD")
! => .true.
currency_amount(5500, "HD") < currency_amount(5000, "HD")
! => .false.
currency_amount(5500, "USD") > currency_amount(5000, "HD")
! => .false.
```

## 3. Add and subtract currency amounts

Complete the functions behind `+` and `-`.
Each takes two `currency_amount` arguments, `a` and `b`, and returns a new `currency_amount`:

- `add_amounts`, for `+`, returns the sum of two amounts;
- `subtract_amounts`, for `-`, returns the first amount minus the second.

Both amounts always have the same currency, and the result has it too.

```fortran
currency_amount(5500, "HD") + currency_amount(10000, "HD")
! => currency_amount(15500, "HD")
currency_amount(10000, "HD") - currency_amount(5500, "HD")
! => currency_amount(4500, "HD")
```

## 4. Multiply and divide currency amounts

Inflation means that prices are often multiplied or divided by a factor, a `double precision` number.
Complete the functions behind `*` and `/`.
Each takes a `currency_amount` argument, `amount`, and a `double precision` argument, `factor` or `divisor`, in the order of the operands, and returns a new `currency_amount`:

- `multiply_amount`, for `amount * factor`, and `multiply_amount_left`, for `factor * amount`, multiply the amount by the factor;
- `divide_amount`, for `amount / divisor`, divides the amount by the divisor.

The result has the same currency as the amount, and its cents are rounded to the nearest integer, with halves rounded away from zero.

```fortran
currency_amount(1000, "HD") * 2d0
! => currency_amount(2000, "HD")
0.5d0 * currency_amount(1001, "HD")
! => currency_amount(501, "HD")
currency_amount(1000, "USD") / 3d0
! => currency_amount(333, "USD")
```

## 5. Convert a currency amount to a number

Reports need amounts as plain numbers, in whole dollars rather than cents.
Complete the subroutine `amount_to_double`, behind `=`, so that assigning an amount to a `double precision` variable gives its value in dollars.
Its first argument, `converted`, is the `double precision` variable on the left of `=`, and its second, `amount`, is the `currency_amount` on the right.

```fortran
double precision :: dollars

dollars = currency_amount(5550, "HD")
! dollars => 55.5d0
```

## 6. Exchange currencies

The Central Bank has fixed the exchange rate: one US Dollar buys 2000 Hyperian Dollars.
The file declares it as the constant `hd_per_usd`.

Complete the function `exchange`, behind the new operator `.in.`.
It takes a `currency_amount`, `amount`, and a string, `currency`, the name of a currency, and returns a new `currency_amount`: the amount exchanged into that currency.

- An amount in US Dollars exchanged into Hyperian Dollars is multiplied by the rate.
- An amount in Hyperian Dollars exchanged into US Dollars is divided by the rate, and rounded to the nearest cent, with halves rounded away from zero.
- An amount exchanged into its own currency does not change.

```fortran
currency_amount(500, "USD") .in. "HD"
! => currency_amount(1000000, "HD")
currency_amount(3100, "HD") .in. "USD"
! => currency_amount(2, "USD")
currency_amount(1234, "USD") .in. "USD"
! => currency_amount(1234, "USD")
```
