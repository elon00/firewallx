-- Grounded in firewallx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def firewallxUnitCostWei : Nat := 100000
def firewallxMaxCap : Nat := 10000
def firewallxDecimals : Nat := 18
inductive FirewallxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
