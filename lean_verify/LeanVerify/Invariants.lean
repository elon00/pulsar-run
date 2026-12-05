import LeanVerify.Transitions
namespace LeanVerify
def pulsar_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pulsar_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
