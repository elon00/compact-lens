import LeanVerify.Correctness
namespace LeanVerify
def compact_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (compact_lensMint compact_lensInit 2 (2 * compact_lensUnitCostWei)).isSome = true := by decide
example : compact_lensMint { compact_lensInit with locked := 2 } 1 compact_lensUnitCostWei = none := by decide
example : compact_lensAcceptOwner compact_lensInit 0 = none := by decide
end LeanVerify
