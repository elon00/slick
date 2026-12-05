import LeanVerify.Transitions
namespace LeanVerify
def slickSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= slickMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
