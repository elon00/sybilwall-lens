import LeanVerify.Invariants
namespace LeanVerify
theorem sybilwall_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sybilwall_lensMint st amt val = none := by
  simp [sybilwall_lensMint, hLock]

theorem sybilwall_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sybilwall_lensUnitCostWei) : sybilwall_lensMint st amt val = none := by
  unfold sybilwall_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem sybilwall_lens_zero_owner_rejected (st : ContractState) :
    sybilwall_lensAcceptOwner st 0 = none := by
  simp [sybilwall_lensAcceptOwner]
end LeanVerify
