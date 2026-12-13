module robot_revolution
  implicit none

contains

  ! Task 1
  function orient_robot(vectors) result(orientation)
    double precision, intent(in) :: vectors(:, :)
    double precision :: orientation(size(vectors, 1), size(vectors, 2))

    orientation = -1d0 ! Replace this line with your implementation
  end function orient_robot

  ! Task 2
  function rotate_robot(orientation, angle) result(rotated)
    double precision, intent(in) :: orientation(:, :)
    double precision, intent(in) :: angle
    double precision :: rotated(size(orientation, 1), size(orientation, 2))

    rotated = -1d0 ! Replace this line with your implementation
  end function rotate_robot

  ! Task 3
  logical function robot_oriented(orientation, direction)
    double precision, intent(in) :: orientation(:, :)
    double precision, intent(in) :: direction(:)

    robot_oriented = .false. ! Replace this line with your implementation
  end function robot_oriented

  ! Task 4
  function body_location(orientation, position) result(body)
    double precision, intent(in) :: orientation(:, :)
    double precision, intent(in) :: position(:)
    double precision :: body(size(orientation, 1), size(orientation, 2))

    body = -1d0 ! Replace this line with your implementation
  end function body_location

end module robot_revolution
