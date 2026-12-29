# Instructions append

## Track-specific instructions

Fortran has a built-in `complex` type, but don't use it in this exercise.
The stub defines a derived type, `complex_number`, for you to use instead.
The tests need its components `re` and `im`, so don't rename them.

The stub also has interfaces that connect your functions to the operators `+`, `-`, `*` and `/`, and to the names `abs` and `exp`.
Each operator has three functions, because either operand can be a real number.
All real numbers are double precision.
