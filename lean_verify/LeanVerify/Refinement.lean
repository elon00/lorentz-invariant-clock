import LeanVerify.Correctness
namespace LeanVerify
def lorentz_invariant_clockInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lorentz_invariant_clockMint lorentz_invariant_clockInit 2 (2 * lorentz_invariant_clockUnitCostWei)).isSome = true := by decide
example : lorentz_invariant_clockMint { lorentz_invariant_clockInit with locked := 2 } 1 lorentz_invariant_clockUnitCostWei = none := by decide
example : lorentz_invariant_clockAcceptOwner lorentz_invariant_clockInit 0 = none := by decide
end LeanVerify
