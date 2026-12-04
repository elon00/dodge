import LeanVerify.Transitions
namespace LeanVerify
def dodgeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dodgeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
