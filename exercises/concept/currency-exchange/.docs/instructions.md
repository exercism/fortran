# Instructions

Your friend Chandler plans to visit exotic countries all around the world.
Sadly, Chandler's math skills are not good.
He is worried about being scammed by currency exchanges during his trip, and he wants you to make a currency calculator for him.

The file `currency_exchange.f90` already declares all six functions, but each one returns `-1` or `-1.0d0`.
Replace each placeholder with your own code.

## 1. Estimate the value after an exchange

Complete the `exchange_money` function, which takes two `double precision` arguments:

1. `budget`: the amount of money you are planning to exchange;
2. `exchange_rate`: the amount of your own currency that equals one unit of the foreign currency.

It returns the value of the exchanged currency, as a `double precision`.

For example, if your currency is USD, and you exchange USD for EUR with an exchange rate of `1.2d0`, then 1.20 USD buys 1 EUR.

```fortran
exchange_money(127.5d0, 1.2d0)
! => 106.25d0
```

## 2. Calculate the money left after an exchange

Complete the `get_change` function, which takes two `double precision` arguments:

1. `budget`: the amount of money before the exchange;
2. `exchanging_value`: the amount of money that is taken from the budget to be exchanged.

It returns the amount of money that is left from the budget, as a `double precision`.

```fortran
get_change(127.5d0, 120.0d0)
! => 7.5d0
```

## 3. Calculate the value of bills

The exchange booth pays out only in bills of one value, the *denomination*.

Complete the `get_value_of_bills` function, which takes two `integer` arguments:

1. `denomination`: the value of a single bill;
2. `number_of_bills`: the number of bills.

It returns the total value of the bills, as an `integer`.

```fortran
get_value_of_bills(5, 128)
! => 640
```

## 4. Calculate the number of bills

Complete the `get_number_of_bills` function, which takes two arguments:

1. `amount`: an amount of money, as a `double precision`;
2. `denomination`: the value of a single bill, as an `integer`.

It returns the number of whole bills that fit into `amount`, as an `integer`.
The booth cannot pay out part of a bill, so round down to the nearest whole bill.

```fortran
get_number_of_bills(127.5d0, 5)
! => 25
```

## 5. Calculate the leftover after exchanging into bills

Complete the `get_leftover_of_bills` function, which takes the same two arguments as `get_number_of_bills`.

It returns the amount left over after paying out `amount` in bills of the given denomination, as a `double precision`.
The booth keeps this leftover, so it is very important to know exactly how much it is.

```fortran
get_leftover_of_bills(127.5d0, 20)
! => 7.5d0
```

## 6. Calculate the value after an exchange, with the fee

Complete the `exchangeable_value` function, which takes four arguments:

1. `budget`: the amount of money you are planning to exchange, as a `double precision`;
2. `exchange_rate`: the exchange rate, as a `double precision`;
3. `spread`: the booth's fee, a whole-number percentage, as an `integer`;
4. `denomination`: the value of a single bill, as an `integer`.

The booth adds its fee to the exchange rate.
If 1.00 EUR costs 1.20 USD and the spread is `10`, the booth charges 1.32 USD for 1 EUR, since 10% of 1.20 is 0.12.

The function returns the total value of the bills you receive in the new currency, after the fee, as an `integer`.
Remember that the booth pays out only whole bills.

```fortran
exchangeable_value(127.25d0, 1.2d0, 10, 20)
! => 80

exchangeable_value(127.25d0, 1.2d0, 10, 5)
! => 95
```
