import LeanVerify.Transitions
namespace LeanVerify
def tyto_silent_hunterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tyto_silent_hunterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
