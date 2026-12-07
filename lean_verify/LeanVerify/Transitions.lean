import LeanVerify.State
namespace LeanVerify
def mustela_tunnel_proxyMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * mustela_tunnel_proxyUnitCostWei then none
  else if st.totalSupply + amount > mustela_tunnel_proxyMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def mustela_tunnel_proxyAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
