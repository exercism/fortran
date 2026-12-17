module coordinate_transformation
  implicit none

contains

  ! Task 1
  elemental double precision function scale_coordinate(coordinate, factor)
    double precision, intent(in) :: coordinate, factor

    scale_coordinate = -1d0 ! Replace this line with your implementation
  end function scale_coordinate

  ! Task 2
  elemental double precision function translate_coordinate(coordinate, delta)
    double precision, intent(in) :: coordinate, delta

    translate_coordinate = -1d0 ! Replace this line with your implementation
  end function translate_coordinate

  ! Task 3
  elemental double precision function transform_coordinate(coordinate, delta, factor)
    double precision, intent(in) :: coordinate, delta, factor

    transform_coordinate = -1d0 ! Replace this line with your implementation
  end function transform_coordinate

  ! Task 4
  pure double precision function distance(start, finish)
    double precision, intent(in) :: start(:), finish(:)

    distance = -1d0 ! Replace this line with your implementation
  end function distance

  ! Task 5
  ! Write an elemental function that wraps a single longitude here, then use it in `wrap_longitudes`

  pure function wrap_longitudes(longitudes) result(wrapped)
    double precision, intent(in) :: longitudes(:)
    double precision :: wrapped(size(longitudes))

    wrapped = -999d0 ! Replace this line with your implementation
  end function wrap_longitudes

end module coordinate_transformation
