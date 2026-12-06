import LeanVerify.Transitions
namespace LeanVerify
def mustela_tunnel_proxySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mustela_tunnel_proxyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
