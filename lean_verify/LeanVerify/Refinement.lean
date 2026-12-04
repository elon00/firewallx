import LeanVerify.Correctness
namespace LeanVerify
def firewallxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (firewallxMint firewallxInit 2 (2 * firewallxUnitCostWei)).isSome = true := by decide
example : firewallxMint { firewallxInit with locked := 2 } 1 firewallxUnitCostWei = none := by decide
example : firewallxAcceptOwner firewallxInit 0 = none := by decide
end LeanVerify
