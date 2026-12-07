import LeanVerify.Invariants
namespace LeanVerify
theorem lorentz_invariant_clock_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lorentz_invariant_clockMint st amt val = none := by
  simp [lorentz_invariant_clockMint, hLock]

theorem lorentz_invariant_clock_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lorentz_invariant_clockUnitCostWei) : lorentz_invariant_clockMint st amt val = none := by
  unfold lorentz_invariant_clockMint
  simp [Nat.not_le_of_lt hUnder]

theorem lorentz_invariant_clock_zero_owner_rejected (st : ContractState) :
    lorentz_invariant_clockAcceptOwner st 0 = none := by
  simp [lorentz_invariant_clockAcceptOwner]
end LeanVerify
