import LeanVerify.Invariants
namespace LeanVerify
theorem safex_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : safex_runMint st amt val = none := by
  simp [safex_runMint, hLock]

theorem safex_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * safex_runUnitCostWei) : safex_runMint st amt val = none := by
  unfold safex_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem safex_run_zero_owner_rejected (st : ContractState) :
    safex_runAcceptOwner st 0 = none := by
  simp [safex_runAcceptOwner]
end LeanVerify
