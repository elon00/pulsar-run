import LeanVerify.Invariants
namespace LeanVerify
theorem pulsar_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pulsar_runMint st amt val = none := by
  simp [pulsar_runMint, hLock]

theorem pulsar_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pulsar_runUnitCostWei) : pulsar_runMint st amt val = none := by
  unfold pulsar_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem pulsar_run_zero_owner_rejected (st : ContractState) :
    pulsar_runAcceptOwner st 0 = none := by
  simp [pulsar_runAcceptOwner]
end LeanVerify
