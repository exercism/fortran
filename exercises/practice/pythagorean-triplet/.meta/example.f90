module pythagorean_triplet
  use, intrinsic :: iso_fortran_env, only: int64
  implicit none

contains

  ! Find all a < b < c with a**2 + b**2 = c**2 and a + b + c = n.
  ! Returns one triplet per row, in ascending order of a.
  function triplets_with_sum(n) result(triplets)
    integer, intent(in) :: n
    integer, dimension(:, :), allocatable :: triplets
    integer, dimension(:), allocatable :: found
    integer(int64) :: numerator, denominator
    integer :: a, b

    allocate(found(0))
    do a = 1, n / 3
      ! Substituting c = n - a - b gives b = n(n - 2a) / 2(n - a)
      numerator = int(n, int64) * (n - 2 * a)
      denominator = 2 * (int(n, int64) - a)
      b = int(numerator / denominator)

      if (b <= a) exit ! b decreases as a increases
      if (mod(numerator, denominator) == 0) found = [found, a, b, n - a - b]
    end do

    triplets = transpose(reshape(found, [3, size(found) / 3]))
  end function triplets_with_sum

end module pythagorean_triplet
