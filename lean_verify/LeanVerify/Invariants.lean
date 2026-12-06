import LeanVerify.Transitions
namespace LeanVerify
def safex_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= safex_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
