import LeanVerify.Transitions
namespace LeanVerify
def augurx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= augurx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
