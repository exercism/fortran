# Hints

## General

- Each task can be done in a single line with complex arithmetic, without working out `x` and `y` separately.
- Always give the kind to `cmplx`: without it, the result has single precision, and the tests notice.
- `acos(-1d0)` is π.

## 1. Construct a complex number from Cartesian coordinates

- `cmplx` builds a complex number from its real and imaginary parts.

## 2. Construct a complex number from polar coordinates

- The point at distance `r` and angle `theta` is `r` times the complex number with distance `1` and angle `theta`.
- That number has the real part `cos(theta)` and the imaginary part `sin(theta)`; `exp` of an imaginary number gives it too.

## 3. Rotate a point

- Multiplying by a complex number with distance `1` adds its angle to the point's angle, and keeps the point's distance.
- The function of task 2 can build that number.

## 4. Displace a point along its radius

- `abs` gives the distance of the point from the origin.
- Multiplying by a positive real number keeps the angle and scales the distance, so work out the factor that turns the old distance into the new one.

## 5. Find the song

- The functions of tasks 3 and 4 do all the work; the order matters.
