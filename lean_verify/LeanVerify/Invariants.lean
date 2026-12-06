import LeanVerify.Transitions
namespace LeanVerify
def lorentz_invariant_clockSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lorentz_invariant_clockMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
