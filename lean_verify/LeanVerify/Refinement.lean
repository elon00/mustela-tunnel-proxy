import LeanVerify.Correctness
namespace LeanVerify
def mustela_tunnel_proxyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mustela_tunnel_proxyMint mustela_tunnel_proxyInit 2 (2 * mustela_tunnel_proxyUnitCostWei)).isSome = true := by decide
example : mustela_tunnel_proxyMint { mustela_tunnel_proxyInit with locked := 2 } 1 mustela_tunnel_proxyUnitCostWei = none := by decide
example : mustela_tunnel_proxyAcceptOwner mustela_tunnel_proxyInit 0 = none := by decide
end LeanVerify
