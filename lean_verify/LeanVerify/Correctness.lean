import LeanVerify.Security
namespace LeanVerify
theorem mustela_tunnel_proxy_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : mustela_tunnel_proxyMint st amt val = some st') :
    st'.totalSupply <= mustela_tunnel_proxyMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold mustela_tunnel_proxyMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem mustela_tunnel_proxy_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : mustela_tunnel_proxyMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold mustela_tunnel_proxyMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
