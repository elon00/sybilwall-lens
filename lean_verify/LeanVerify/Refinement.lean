import LeanVerify.Correctness
namespace LeanVerify
def sybilwall_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sybilwall_lensMint sybilwall_lensInit 2 (2 * sybilwall_lensUnitCostWei)).isSome = true := by decide
example : sybilwall_lensMint { sybilwall_lensInit with locked := 2 } 1 sybilwall_lensUnitCostWei = none := by decide
example : sybilwall_lensAcceptOwner sybilwall_lensInit 0 = none := by decide
end LeanVerify
