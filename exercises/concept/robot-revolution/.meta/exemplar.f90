module robot_revolution
  implicit none

contains

  ! Task 1
  function orient_robot(vectors) result(orientation)
    double precision, intent(in) :: vectors(:, :)
    double precision :: orientation(size(vectors, 1), size(vectors, 2))

    orientation = vectors / spread(norm2(vectors, dim=1), dim=1, ncopies=size(vectors, 1))
  end function orient_robot

  ! Task 2
  function rotate_robot(orientation, angle) result(rotated)
    double precision, intent(in) :: orientation(:, :)
    double precision, intent(in) :: angle
    double precision :: rotated(size(orientation, 1), size(orientation, 2))
    double precision :: rotation(2, 2)

    rotation = reshape([cos(angle), -sin(angle), &
                        sin(angle),  cos(angle)], [2, 2], order=[2, 1])
    rotated = matmul(rotation, orientation)
  end function rotate_robot

  ! Task 3
  logical function robot_oriented(orientation, direction)
    double precision, intent(in) :: orientation(:, :)
    double precision, intent(in) :: direction(:)

    robot_oriented = abs(dot_product(orientation(:, 2), direction) / norm2(direction) - 1) < 1d-9
  end function robot_oriented

  ! Task 4
  function body_location(orientation, position) result(body)
    double precision, intent(in) :: orientation(:, :)
    double precision, intent(in) :: position(:)
    double precision :: body(size(orientation, 1), size(orientation, 2))

    body = orientation + spread(position, dim=2, ncopies=size(orientation, 2))
  end function body_location

end module robot_revolution
