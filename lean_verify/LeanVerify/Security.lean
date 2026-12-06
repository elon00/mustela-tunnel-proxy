import LeanVerify.Invariants
namespace LeanVerify
theorem mustela_tunnel_proxy_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mustela_tunnel_proxyMint st amt val = none := by
  simp [mustela_tunnel_proxyMint, hLock]

theorem mustela_tunnel_proxy_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mustela_tunnel_proxyUnitCostWei) : mustela_tunnel_proxyMint st amt val = none := by
  unfold mustela_tunnel_proxyMint
  simp [Nat.not_le_of_lt hUnder]

theorem mustela_tunnel_proxy_zero_owner_rejected (st : ContractState) :
    mustela_tunnel_proxyAcceptOwner st 0 = none := by
  simp [mustela_tunnel_proxyAcceptOwner]
end LeanVerify
