import LeanVerify.Transitions
namespace LeanVerify
def lungeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lungeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
