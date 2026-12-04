import LeanVerify.Transitions
namespace LeanVerify
def curatorxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= curatorxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
