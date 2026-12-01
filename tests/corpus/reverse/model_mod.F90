!> abstract type implemented in C++ (interop = "cpp"): stored argument of a binding with a Fortran default (2-stage setup)
module model_mod
  use step_counter_mod, only: StepCounter_type
  implicit none
  private
  public :: Model_type

  type, abstract :: Model_type
    type(StepCounter_type), pointer :: counter => null()   !< kept counter (owned wrapper in C++)
    integer :: maxSteps = 10                      !< limit of track (constant: set by the C++ constructor)
    integer, allocatable :: history(:)            !< Fortran only (reported: no C++ member)
  contains
    procedure :: setup                            !< first stage: keeps the counter (stored); C++ calls it first
    procedure :: track                            !< steps the kept counter
    procedure(run_iface), deferred :: run
  end type Model_type

  abstract interface
    subroutine run_iface(this)
      import :: Model_type
      class(Model_type), intent(inout) :: this
    end subroutine run_iface
  end interface

contains

  !> keeps the counter and steps it once
  subroutine setup(this, counter)
    class(Model_type), intent(inout) :: this
    type(StepCounter_type), pointer, intent(in) :: counter     !< counter (the caller owns it)
    this%counter => counter
    call counter%step()                           ! the dummy after the pointer assignment: the component in C++
  end subroutine setup

  !> steps the kept counter
  subroutine track(this)
    class(Model_type), intent(inout) :: this
    if (this%counter%count < this%maxSteps) call this%counter%step()
  end subroutine track

end module model_mod
