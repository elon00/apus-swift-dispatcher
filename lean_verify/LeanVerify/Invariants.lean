import LeanVerify.Transitions
namespace LeanVerify
def apus_swift_dispatcherSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= apus_swift_dispatcherMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
