!> objects of an unwrapped array in a wrapped class (-W), through a hand-written accessor
module blocks_obj_user_mod
  use blocks_mod, only: Blocks_type
  implicit none
contains
  real function apply_all(b, x)
    type(Blocks_type), intent(in) :: b
    real, intent(in) :: x
    integer :: i
    apply_all = 0.0
    do i = 1, size(b%arr)
      apply_all = apply_all + b%arr(i)%p%apply(x) + b%arr(i)%offset1
    end do
  end function apply_all
end module blocks_obj_user_mod
