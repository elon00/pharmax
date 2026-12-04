import LeanVerify.Transitions
namespace LeanVerify
def pharmaxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pharmaxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
