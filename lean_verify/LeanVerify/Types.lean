-- Grounded in lorentz-invariant-clock (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lorentz_invariant_clockUnitCostWei : Nat := 100000
def lorentz_invariant_clockMaxCap : Nat := 10000
def lorentz_invariant_clockDecimals : Nat := 18
inductive LorentzInvariantClockErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
