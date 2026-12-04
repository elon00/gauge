import LeanVerify.Transitions
namespace LeanVerify
def gaugeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gaugeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
