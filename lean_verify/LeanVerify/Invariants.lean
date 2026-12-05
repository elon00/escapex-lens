import LeanVerify.Transitions
namespace LeanVerify
def escapex_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= escapex_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
