# Instructions

Your company has been working with mapping data to build web pages.
You have been asked to write some functions that move and resize the points on a map.

A point is an array of `double precision` coordinates: two for a point on a flat map, and three when it also has a height.
Your functions should work on points of any number of coordinates, without taking them apart into separate `x` and `y` values.

The file `coordinate_transformation.f90` already declares the four functions, each with the `elemental` or `pure` prefix it needs.
Each one returns `-1d0`; replace each placeholder with your own code.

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
