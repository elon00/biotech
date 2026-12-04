import LeanVerify.Transitions
namespace LeanVerify
def biotechSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= biotechMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
