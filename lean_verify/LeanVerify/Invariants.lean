import LeanVerify.Transitions
namespace LeanVerify
def daoxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= daoxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
