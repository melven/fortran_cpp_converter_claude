!> derived wrapped counter (adds methods only), argument of a C++ implementation (reverse/tracker_mod)
module step_counter_mod
  use counter_mod, only: Counter_type
  implicit none
  private
  public :: StepCounter_type

  type, extends(Counter_type) :: StepCounter_type
  contains
    procedure :: step
  end type StepCounter_type

contains

  !> adds one
  subroutine step(this)
    class(StepCounter_type), intent(inout) :: this
    call this%add(1)
  end subroutine step

end module step_counter_mod
