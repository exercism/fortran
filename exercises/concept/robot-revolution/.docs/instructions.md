# Instructions

You are an intern at a recycling center, which is building a robot to carry boxes of recycling around the sorting floor.
A senior engineer is programming the arm that picks up and drops the boxes.
You have been asked to write some functions that control the motion of the robot.

The robot moves in a plane, so every point and direction is a vector of two `double precision` numbers, x and y.

The file `robot_revolution.f90` already declares all four functions, but `robot_oriented` returns `.false.`, and each of the others returns a matrix filled with `-1.0d0`.

## 1. Orient the robot

To keep track of its orientation and size, the robot has three markers, each 1 unit of distance from its center.
To set up the robot, take three directions, normalize each one to length 1, and put them in a matrix.

Complete the `orient_robot` function.
It takes `vectors`, a `double precision` matrix of 2 rows and 3 columns, in which each column is a direction.
It returns a matrix of the same shape, in which each column is normalized.

Since `reshape` fills a matrix column by column, the directions `(-1, 1)`, `(1, 0)` and `(-1, -1)` can be listed in order:

```fortran
orient_robot(reshape([-1d0, 1d0, 1d0, 0d0, -1d0, -1d0], [2, 3]))
! => -0.7071  1.0  -0.7071
!     0.7071  0.0  -0.7071
```

The results are shown here rounded to 4 decimal places.
This matrix is the *orientation matrix* of the robot.

## 2. Rotate the robot

To change the direction in which the robot moves, it must turn to face where it wants to go.

Complete the `rotate_robot` function.
It takes `orientation`, an orientation matrix, and `angle`, a `double precision` angle in radians.
It returns the orientation matrix rotated *counterclockwise* by `angle`.
A negative angle rotates it clockwise.

With `orientation` set to the result of the example in task 1, and `pi` to π:

```fortran
rotate_robot(orientation, pi / 2)
! => -0.7071  0.0   0.7071
!    -0.7071  1.0  -0.7071
```

## 3. Check for correct orientation

Before the robot moves, it must check that it faces the right way.
The second column of the orientation matrix is the direction the robot faces.

Complete the `robot_oriented` function.
It takes `orientation`, an orientation matrix, and `direction`, a vector of two `double precision` numbers, which is not `(0, 0)`.
It returns `.true.` if the robot faces the same way as `direction`, and `.false.` otherwise.
They face the same way if the dot product of the two directions, both with length 1, is within `1d-9` of 1.
The length of `direction` makes no difference.

With `orientation` set to the result of the example in task 1:

```fortran
robot_oriented(orientation, [5d0, 0d0])    ! => .true.
robot_oriented(orientation, [0d0, 3d0])    ! => .false.
robot_oriented(orientation, [-2d0, 0d0])   ! => .false.
```

## 4. Find the robot's body coordinates

The orientation matrix gives the positions of the three markers relative to the center of the robot.
To avoid collisions as it moves, the robot needs their positions relative to the origin.

Complete the `body_location` function.
It takes `orientation`, an orientation matrix, and `position`, the position of the robot's center as a vector of two `double precision` numbers.
It returns the positions of the three markers, as columns of a matrix of the same shape as `orientation`.

With `orientation` set to the result of the example in task 1:

```fortran
body_location(orientation, [5d0, 3d0])
! => 4.2929  6.0  4.2929
!    3.7071  3.0  2.2929
```
