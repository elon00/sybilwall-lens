import LeanVerify.Transitions
namespace LeanVerify
def sybilwall_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sybilwall_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
