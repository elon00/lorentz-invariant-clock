import LeanVerify.Security
namespace LeanVerify
theorem lorentz_invariant_clock_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : lorentz_invariant_clockMint st amt val = some st') :
    st'.totalSupply <= lorentz_invariant_clockMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold lorentz_invariant_clockMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem lorentz_invariant_clock_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : lorentz_invariant_clockMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold lorentz_invariant_clockMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
