!> a Fortran implementation of model_mod's type (translated): uses the kept counter through its getter
module linear_model_mod
  use model_mod, only: Model_type
  implicit none
  private
  public :: LinearModel_type
  !> a model implemented in Fortran, translated to C++
  type, extends(Model_type) :: LinearModel_type
  contains
    procedure :: run => linear_run
  end type LinearModel_type
contains
  !> steps twice
  subroutine linear_run(this)
    class(LinearModel_type), intent(inout) :: this
    call this%counter%step()
    call this%track()
  end subroutine linear_run
end module linear_model_mod
