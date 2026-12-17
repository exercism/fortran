# About

Many programs need random values: to roll dice in a game, to shuffle a deck of cards, to choose test data, or to simulate events in the real world.

A computer is deterministic, so it makes them with a *pseudorandom number generator*: an algorithm that calculates each number from a hidden *state*, and updates the state each time.
The numbers pass statistical tests of randomness, and are good enough for games and simulations.
They are not suitable for cryptography, such as making passwords or keys: anyone who learns the state can predict every number that follows.
Standard Fortran has no cryptographically secure generator.

## `random_number`

Fortran's built-in generator is the intrinsic subroutine `random_number`.
Like any subroutine, from the [Subroutines concept][concept-subroutines], it is run with `call`, and stores its result in its argument, which has `intent(out)`:

```fortran
double precision :: x

call random_number(x)   ! x => 0.78313925682867491, for example
```

The result is *uniformly distributed* from 0 up to, but not including, 1: every value in that range is equally likely, and the result is never exactly 1.
It may be exactly 0, though rarely.

The argument can be a real of any kind, including a `real` or a `double precision`, or an array of reals of any shape, which is filled with independent random numbers:

```fortran
double precision :: xs(1000)
real :: grid(10, 10)

call random_number(xs)
call random_number(grid)
```

Filling an array in one call is shorter than a loop, and usually faster.
`random_number` has no integer version.

The standard does not say which algorithm `random_number` uses.
Current versions of GFortran use `xoshiro256**`, which is fast and has a very long period, and other compilers use others.
So the same seed gives different sequences with different compilers, and even with different versions of one compiler.

## Scaling to a range

To get a real from `low` up to `high`, scale and shift:

```fortran
call random_number(x)
x = low + (high - low) * x
```

The result is below `high`, except that rounding can, very rarely, give `high` itself.

With arrays, the whole-array arithmetic of the [Array Operations concept][concept-array-operations] scales every element at once:

```fortran
call random_number(xs)
xs = -1.0d0 + 2.0d0 * xs   ! each from -1.0d0 up to 1.0d0
```

## Random integers

For a random integer from `low` to `high`, both included, there are `high - low + 1` possible values:

```fortran
call random_number(x)
n = low + floor((high - low + 1) * x)
```

`(high - low + 1) * x` is from `0` up to, but not including, `high - low + 1`, so `floor` gives each integer from `0` to `high - low` with the same probability.

Off-by-one mistakes are common here:

- `low + floor((high - low) * x)` never gives `high`;
- `low + nint((high - low) * x)` gives every value, but `low` and `high` only half as often as the others, since only half an interval rounds to each of them;
- `low + ceiling((high - low + 1) * x)` gives values from `low + 1` to `high + 1`, and `low` only when `x` is exactly 0.

## Random choices and shuffles

A random index chooses an element of an array, or a character of a string:

```fortran
call random_number(x)
i = 1 + floor(size(values) * x)
choice = values(i)
```

Choices made this way are independent, so the same element can come up more than once: this is *sampling with replacement*.
To choose `k` different elements, *sampling without replacement*, shuffle the array and take its first `k` elements.

The *Fisher–Yates shuffle* puts an array in a random order, with every order equally likely.
Working from the end of the array, it swaps each element with one at a random position up to and including its own:

```fortran
subroutine shuffle(values)
  integer, intent(inout) :: values(:)
  double precision :: x
  integer :: i, j, temp

  do i = size(values), 2, -1
    call random_number(x)
    j = 1 + floor(i * x)          ! from 1 to i
    temp = values(i)
    values(i) = values(j)
    values(j) = temp
  end do
end subroutine shuffle
```

To choose only `k` elements, the loop can stop after `k` swaps, working from the start instead: swap position `i` with a random position from `i` to `size(values)`, for `i` from 1 to `k`, then take `values(:k)`.

A tempting mistake is to swap each element with one at a random position anywhere in the array.
That gives every element a new place, but some orders come up more often than others.

## Seeding

The state of the generator starts from a *seed*.
The intrinsic subroutine `random_seed` reads or sets it, with one of three optional arguments, called by keyword:

- `call random_seed()`, with no argument, sets a new seed chosen by the compiler;
- `call random_seed(size=n)` stores in `n` how many integers make up the seed;
- `call random_seed(put=seed)` sets the seed from an integer array of that size, and `call random_seed(get=seed)` stores the current seed in it.

The size of the seed depends on the compiler, so the array is usually allocatable, from the [Allocatable Arrays concept][concept-allocatable-arrays]:

```fortran
integer :: n
integer, allocatable :: seed(:)

call random_seed(size=n)
allocate(seed(n))
seed = 42
call random_seed(put=seed)
```

After the same `put`, `random_number` gives the same sequence again.
A fixed seed makes a simulation repeatable, which helps when looking for a bug, or comparing two versions of a program.
Which seed is chosen does not matter, as long as it is the same each time.

What happens when a program does not call `random_seed` is up to the compiler.
Recent versions of GFortran, such as GFortran 13, start the generator from an unpredictable seed, so each run gives different numbers.
Some other compilers start from the same seed every time.
To be sure of either behavior, call `random_seed` yourself.

Fortran 2018 adds the subroutine `random_init(repeatable, image_distinct)`, which chooses between the two in one call.
It is not part of Fortran 2008: with `-std=f2008`, GFortran warns that it is treated as an external procedure, and linking then fails with `undefined reference to 'random_init_'`.

## Other distributions

`random_number` gives a uniform distribution only.
Others can be built from it.
For example, the Box–Muller transform turns two uniform numbers into one from the *normal* or Gaussian distribution, the "bell curve", with mean 0 and standard deviation 1:

```fortran
call random_number(u1)
call random_number(u2)
z = sqrt(-2.0d0 * log(1.0d0 - u1)) * cos(2.0d0 * acos(-1.0d0) * u2)
```

`1.0d0 - u1` is from just above 0 up to 1, so the logarithm is never of 0.
Scale and shift `z` for another mean and standard deviation: `mean + sd * z`.

## Testing random code

A test cannot check the exact value of a random result, but it can check its properties: that every result is in range, that every possible value comes up, and that each part of the range gets about its share.
With enough samples, a test of a correct solution fails so rarely by chance that it never happens in practice.
A fixed seed is another option, but its results depend on the compiler.

## Further reading

- [GNU Fortran: RANDOM_NUMBER][ref-gfortran-random-number]
- [GNU Fortran: RANDOM_SEED][ref-gfortran-random-seed]
- [Wikipedia: Pseudorandom number generator][wiki-prng]
- [Wikipedia: Fisher–Yates shuffle][wiki-fisher-yates]
- [Wikipedia: Box–Muller transform][wiki-box-muller]

[concept-allocatable-arrays]: https://exercism.org/tracks/fortran/concepts/allocatable-arrays
[concept-array-operations]: https://exercism.org/tracks/fortran/concepts/array-operations
[concept-subroutines]: https://exercism.org/tracks/fortran/concepts/subroutines
[ref-gfortran-random-number]: https://gcc.gnu.org/onlinedocs/gfortran/RANDOM_005fNUMBER.html
[ref-gfortran-random-seed]: https://gcc.gnu.org/onlinedocs/gfortran/RANDOM_005fSEED.html
[wiki-box-muller]: https://en.wikipedia.org/wiki/Box%E2%80%93Muller_transform
[wiki-fisher-yates]: https://en.wikipedia.org/wiki/Fisher%E2%80%93Yates_shuffle
[wiki-prng]: https://en.wikipedia.org/wiki/Pseudorandom_number_generator
