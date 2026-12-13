module coordinate_transformation
  implicit none

contains

  ! Task 1
  elemental double precision function scale_coordinate(coordinate, factor)
    double precision, intent(in) :: coordinate, factor

    scale_coordinate = coordinate * factor
  end function scale_coordinate

  ! Task 2
  elemental double precision function translate_coordinate(coordinate, delta)
    double precision, intent(in) :: coordinate, delta

    translate_coordinate = coordinate + delta
  end function translate_coordinate

  ! Task 3
  elemental double precision function transform_coordinate(coordinate, delta, factor)
    double precision, intent(in) :: coordinate, delta, factor

    transform_coordinate = scale_coordinate(translate_coordinate(coordinate, delta), factor)
  end function transform_coordinate

  ! Task 4
  pure double precision function distance(start, finish)
    double precision, intent(in) :: start(:), finish(:)

    distance = sqrt(sum((finish - start)**2))
  end function distance

end module coordinate_transformation
