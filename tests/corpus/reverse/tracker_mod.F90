!> abstract type implemented in C++ only (interop = "cpp") with arguments of a derived wrapped type (stored, temporary)
module tracker_mod
  use step_counter_mod, only: StepCounter_type
  implicit none
  private
  public :: Tracker_type

  type, abstract :: Tracker_type
  contains
    procedure(attach_iface), deferred :: attach   !< the C++ implementation keeps the counter (stored)
    procedure(track_iface), deferred :: track     !< steps the stored counter
    procedure(bump_iface), deferred :: bump       !< steps a counter passed for this call (temporary handle)
  end type Tracker_type

  abstract interface
    subroutine attach_iface(this, counter)
      import :: Tracker_type, StepCounter_type
      class(Tracker_type), intent(inout) :: this
      type(StepCounter_type), pointer, intent(in) :: counter
    end subroutine attach_iface

    subroutine track_iface(this)
      import :: Tracker_type
      class(Tracker_type), intent(inout) :: this
    end subroutine track_iface

    subroutine bump_iface(this, counter)
      import :: Tracker_type, StepCounter_type
      class(Tracker_type), intent(inout) :: this
      type(StepCounter_type), intent(inout) :: counter
    end subroutine bump_iface
  end interface

end module tracker_mod
