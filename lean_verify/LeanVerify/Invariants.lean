import LeanVerify.Transitions
namespace LeanVerify
def obscurSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= obscurMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
