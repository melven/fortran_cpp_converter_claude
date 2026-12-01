!> zero-size arrays from C (null pointers): the binding never builds a pointer from the C address
module zero_size_mod
  implicit none
  private
  public :: zs_type

  type :: zs_type
    integer :: calls = 0
  contains
    procedure :: fill
    procedure :: total
    procedure :: columns
  end type zs_type

contains

  !> fills x
  subroutine fill(this, n, x)
    class(zs_type), intent(inout) :: this
    integer, intent(in) :: n           !< size
    real, intent(out) :: x(n)          !< values
    this%calls = this%calls + 1
    x = 1.0
  end subroutine fill

  !> sum of x
  function total(this, x) result(s)
    class(zs_type), intent(in) :: this
    real, intent(in) :: x(:)           !< values
    real :: s
    s = sum(x) + this%calls
  end function total

  !> number of columns of a (also for zero rows)
  function columns(this, n, a) result(k)
    class(zs_type), intent(in) :: this
    integer, intent(in) :: n           !< rows
    real, intent(in) :: a(n, 3)        !< matrix
    integer :: k
    k = size(a, 2) + this%calls - this%calls
  end function columns

end module zero_size_mod
