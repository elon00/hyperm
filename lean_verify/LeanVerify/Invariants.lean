import LeanVerify.Transitions
namespace LeanVerify
def hypermSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hypermMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
