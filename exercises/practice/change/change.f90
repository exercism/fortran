module change
  implicit none

contains

  function find_fewest_coins(coins, target_amount) result(res)
    integer, dimension(:), intent(in) :: coins
    integer, intent(in) :: target_amount
    integer, dimension(:), allocatable :: res

    res = [coins, target_amount] ! Replace this line in your implementation
  end function find_fewest_coins

end module change
