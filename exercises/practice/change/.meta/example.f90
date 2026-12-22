module change
  implicit none

contains

  ! Find the fewest coins that add up to target_amount, in ascending order.
  ! Returns [-1] if target_amount is negative or cannot be made.
  function find_fewest_coins(coins, target_amount) result(res)
    integer, dimension(:), intent(in) :: coins
    integer, intent(in) :: target_amount
    integer, dimension(:), allocatable :: res
    ! For each amount: the fewest coins needed, and the largest of those coins
    integer, dimension(:), allocatable :: fewest, largest
    integer :: amount, remaining, i, coin

    if (target_amount < 0) then
      res = [-1]
      return
    end if

    allocate(fewest(0:target_amount), largest(0:target_amount))
    fewest = huge(fewest)
    fewest(0) = 0
    largest = 0

    do amount = 1, target_amount
      do i = 1, size(coins)
        coin = coins(i)
        if (coin > amount) cycle
        if (fewest(amount - coin) == huge(fewest)) cycle

        if (fewest(amount - coin) + 1 < fewest(amount) .or. &
            (fewest(amount - coin) + 1 == fewest(amount) .and. coin > largest(amount))) then
          fewest(amount) = fewest(amount - coin) + 1
          largest(amount) = coin
        end if
      end do
    end do

    if (fewest(target_amount) == huge(fewest)) then
      res = [-1]
      return
    end if

    ! Trace back from the target, putting the largest coins at the end
    allocate(res(fewest(target_amount)))
    remaining = target_amount
    do i = size(res), 1, -1
      res(i) = largest(remaining)
      remaining = remaining - res(i)
    end do
  end function find_fewest_coins

end module change
