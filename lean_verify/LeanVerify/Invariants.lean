import LeanVerify.Transitions
namespace LeanVerify
def mramSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mramMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
