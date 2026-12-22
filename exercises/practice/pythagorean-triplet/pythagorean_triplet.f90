module pythagorean_triplet
  implicit none

contains

  function triplets_with_sum(n) result(triplets)
    integer, intent(in) :: n
    integer, dimension(:, :), allocatable :: triplets

    triplets = reshape([n], [1, 1]) ! Replace this line in your implementation
  end function triplets_with_sum

end module pythagorean_triplet
