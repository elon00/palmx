import LeanVerify.Transitions
namespace LeanVerify
def palmxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= palmxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
