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

  ! Task 5
  elemental double precision function wrap_longitude(longitude)
    double precision, intent(in) :: longitude

    if (longitude > 180d0) then
      wrap_longitude = longitude - 360d0
    else if (longitude < -180d0) then
      wrap_longitude = longitude + 360d0
    else
      wrap_longitude = longitude
    end if
  end function wrap_longitude

  pure function wrap_longitudes(longitudes) result(wrapped)
    double precision, intent(in) :: longitudes(:)
    double precision :: wrapped(size(longitudes))

    wrapped = wrap_longitude(longitudes)
  end function wrap_longitudes

end module coordinate_transformation
