import LeanVerify.Transitions
namespace LeanVerify
def compact_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= compact_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
