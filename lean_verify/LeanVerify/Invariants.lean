import LeanVerify.Transitions
namespace LeanVerify
def whisprSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= whisprMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
