import LeanVerify.Invariants
namespace LeanVerify
theorem firewallx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : firewallxMint st amt val = none := by
  simp [firewallxMint, hLock]

theorem firewallx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * firewallxUnitCostWei) : firewallxMint st amt val = none := by
  unfold firewallxMint
  simp [Nat.not_le_of_lt hUnder]

theorem firewallx_zero_owner_rejected (st : ContractState) :
    firewallxAcceptOwner st 0 = none := by
  simp [firewallxAcceptOwner]
end LeanVerify
