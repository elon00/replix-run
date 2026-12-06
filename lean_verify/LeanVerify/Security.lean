import LeanVerify.Invariants
namespace LeanVerify
theorem replix_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : replix_runMint st amt val = none := by
  simp [replix_runMint, hLock]

theorem replix_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * replix_runUnitCostWei) : replix_runMint st amt val = none := by
  unfold replix_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem replix_run_zero_owner_rejected (st : ContractState) :
    replix_runAcceptOwner st 0 = none := by
  simp [replix_runAcceptOwner]
end LeanVerify
