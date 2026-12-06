import LeanVerify.Transitions
namespace LeanVerify
def replix_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= replix_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
