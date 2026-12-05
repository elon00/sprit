import LeanVerify.Transitions
namespace LeanVerify
def spritSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spritMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
