import LeanVerify.Transitions
namespace LeanVerify
def firewallxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= firewallxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
