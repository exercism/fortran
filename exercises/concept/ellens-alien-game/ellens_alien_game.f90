module ellens_alien_game
  implicit none

  type :: alien
    ! Task 1: add the components of an alien here
  contains
    procedure :: get_health
    procedure :: get_coordinates
    procedure :: hit
    procedure :: is_alive
    procedure :: teleport
    procedure :: collision_detection
    ! Task 6: add the binding `move_by` here
  end type alien

contains

  ! Task 1
  function new_alien(x, y) result(created)
    integer, intent(in) :: x
    integer, intent(in) :: y
    type(alien) :: created

    created = alien() ! Replace this line with your implementation
  end function new_alien

  integer function get_health(self)
    class(alien), intent(in) :: self

    get_health = -1 ! Replace this line with your implementation
  end function get_health

  function get_coordinates(self) result(coordinates)
    class(alien), intent(in) :: self
    integer :: coordinates(2)

    coordinates = -1 ! Replace this line with your implementation
  end function get_coordinates

  ! Task 2
  subroutine hit(self)
    class(alien), intent(inout) :: self

    ! Replace this comment with your implementation
  end subroutine hit

  ! Task 3
  logical function is_alive(self)
    class(alien), intent(in) :: self

    is_alive = .false. ! Replace this line with your implementation
  end function is_alive

  ! Task 4
  subroutine teleport(self, x_new, y_new)
    class(alien), intent(inout) :: self
    integer, intent(in) :: x_new
    integer, intent(in) :: y_new

    ! Replace this comment with your implementation
  end subroutine teleport

  ! Task 5
  logical function collision_detection(self, other)
    class(alien), intent(in) :: self
    class(alien), intent(in) :: other

    collision_detection = .false. ! Replace this line with your implementation
  end function collision_detection

  ! Task 6
  ! Write the subroutine `move_by` here, then call it through its binding in `move_fleet`

  subroutine move_fleet(aliens, dx, dy)
    type(alien), intent(inout) :: aliens(:)
    integer, intent(in) :: dx
    integer, intent(in) :: dy

    ! Replace this comment with your implementation
  end subroutine move_fleet

end module ellens_alien_game
