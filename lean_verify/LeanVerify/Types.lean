-- Grounded in mustela-tunnel-proxy (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mustela_tunnel_proxyUnitCostWei : Nat := 100000
def mustela_tunnel_proxyMaxCap : Nat := 10000
def mustela_tunnel_proxyDecimals : Nat := 18
inductive MustelaTunnelProxyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
