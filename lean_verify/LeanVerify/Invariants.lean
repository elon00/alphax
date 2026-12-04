import LeanVerify.Transitions
namespace LeanVerify
def alphaxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= alphaxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
