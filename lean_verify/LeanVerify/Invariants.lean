import LeanVerify.Transitions
namespace LeanVerify
def thumbxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= thumbxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
