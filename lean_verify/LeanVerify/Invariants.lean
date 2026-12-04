import LeanVerify.Transitions
namespace LeanVerify
def crestxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= crestxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
