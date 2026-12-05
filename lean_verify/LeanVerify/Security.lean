import LeanVerify.Invariants
namespace LeanVerify
theorem compact_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : compact_lensMint st amt val = none := by
  simp [compact_lensMint, hLock]

theorem compact_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * compact_lensUnitCostWei) : compact_lensMint st amt val = none := by
  unfold compact_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem compact_lens_zero_owner_rejected (st : ContractState) :
    compact_lensAcceptOwner st 0 = none := by
  simp [compact_lensAcceptOwner]
end LeanVerify
