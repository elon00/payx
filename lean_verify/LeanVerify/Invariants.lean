import LeanVerify.Transitions
namespace LeanVerify
def payxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= payxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
