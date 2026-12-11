# Hints

## General

- The Fortran-lang website has an introduction to [variables][ref-fortran-variables] and to [functions][ref-fortran-functions].
- A function's result is the value last assigned to the function's own name.
- `Unused dummy argument` is a warning, not an error.
  It means that a function does not use one of its arguments yet, and goes away when you complete that function.

## 1. Set the expected bake time

- The constant is already declared, near the top of the module.
- Only its value is wrong.

## 2. Calculate the preparation time in minutes

- The function has one argument: the number of layers.
- Each layer takes the same time, so multiply.

## 3. Calculate the remaining oven time in minutes

- A function can use the constant from task 1.
- Subtract the time already spent from the time needed.

## 4. Calculate the total working time in minutes

- This function has two arguments.
- A function can call another function, such as the one you wrote in task 2.

[ref-fortran-functions]: https://fortran-lang.org/learn/quickstart/organising_code/#functions
[ref-fortran-variables]: https://fortran-lang.org/learn/quickstart/variables/
