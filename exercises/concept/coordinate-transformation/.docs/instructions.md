# Instructions

Your company has been working with mapping data to build web pages.
You have been asked to write some functions that move and resize the points on a map.

A point is an array of `double precision` coordinates: two for a point on a flat map, and three when it also has a height.
Your functions should work on points of any number of coordinates, without taking them apart into separate `x` and `y` values.

The file `coordinate_transformation.f90` already declares five functions, each with the `elemental` or `pure` prefix it needs.
The first four return `-1d0`, and the last an array filled with `-999d0`; replace each placeholder with your own code.
In task 5, you will also write an elemental function from scratch.

## 1. Scale a coordinate

Complete the `scale_coordinate` elemental function.
It takes a `coordinate` and a scaling `factor`, both `double precision`, and returns the coordinate multiplied by the factor.

Since it is elemental, it also scales every coordinate of a point at once.
The factor can be one number for every coordinate, or an array with one factor for each coordinate:

```fortran
scale_coordinate(10d0, 0.5d0)                     ! => 5d0
scale_coordinate([0.5d0, 1.5d0], 3d0)            ! => [1.5d0, 4.5d0]
scale_coordinate([10d0, 5d0], [0.5d0, 0.8d0])    ! => [5d0, 4d0]
```

## 2. Translate a coordinate

Complete the `translate_coordinate` elemental function.
It takes a `coordinate` and a distance `delta`, both `double precision`, and returns the coordinate moved by `delta`.

```fortran
translate_coordinate(2d0, 0.5d0)                              ! => 2.5d0
translate_coordinate([4d0, 3d0], [0.5d0, 1d0])                ! => [4.5d0, 4d0]
translate_coordinate([4d0, 3d0, 5d0], [0.5d0, 1d0, 1.5d0])    ! => [4.5d0, 4d0, 6.5d0]
```

## 3. Transform a coordinate

Complete the `transform_coordinate` elemental function.
It takes a `coordinate`, a distance `delta` and a scaling `factor`, all `double precision`.
It first translates the coordinate by `delta`, then scales the result by `factor`, and returns that.

The order is important: translating then scaling gives a different result from scaling then translating.

```fortran
transform_coordinate(2d0, 0.5d0, 2d0)                          ! => 5d0
transform_coordinate([2d0, 3d0], [0.5d0, 0.6d0], 2d0)          ! => [5d0, 7.2d0]
transform_coordinate([4d0, 3d0, 1d0], 0.1d0, 1d0)              ! => [4.1d0, 3.1d0, 1.1d0]
```

## 4. Measure the distance between two points

Complete the `distance` function, which is pure, but not elemental.
It takes two points, `start` and `finish`, as arrays of `double precision` coordinates of the same size.
It returns the straight-line distance between them: the square root of the sum of the squares of the differences between their coordinates.

```fortran
distance([0d0, 0d0], [3d0, 4d0])                 ! => 5d0
distance([1d0, 2d0, 3d0], [4d0, 6d0, 15d0])      ! => 13d0
```

This function cannot be elemental: its result depends on every coordinate of both points, not on one coordinate at a time.

## 5. Wrap longitudes

On a map of the world, the first coordinate of a point can be its longitude, in degrees from `-180` to `180`.
Moving a point can take its longitude past the edge of the map, where the numbers start again from the other side: `190` is the same place as `-170`.

First, write an elemental function of your own, `wrap_longitude`, which the file does not declare.
It takes a single `longitude`, a `double precision`, and returns the same place as a longitude from `-180` to `180`:

- above `180`, subtract `360`;
- below `-180`, add `360`;
- otherwise, the longitude does not change.

No longitude is so far out that it needs wrapping more than once.

Then complete the `wrap_longitudes` function, which takes an array of `longitudes`, and returns an array of the same size, with each one wrapped.
Use your elemental function, and no loop.

```fortran
wrap_longitudes([170d0, 190d0, -185d0])    ! => [170d0, -170d0, 175d0]
```

The tests call only `wrap_longitudes`, so they cannot check that your own function is elemental.
