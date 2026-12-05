-- Grounded in compact-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def compact_lensUnitCostWei : Nat := 100000
def compact_lensMaxCap : Nat := 10000
def compact_lensDecimals : Nat := 18
inductive CompactLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
