import LeanVerify.Transitions
namespace LeanVerify
def cartelSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cartelMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
