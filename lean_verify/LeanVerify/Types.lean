-- Grounded in sybilwall-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sybilwall_lensUnitCostWei : Nat := 100000
def sybilwall_lensMaxCap : Nat := 10000
def sybilwall_lensDecimals : Nat := 18
inductive SybilwallLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
