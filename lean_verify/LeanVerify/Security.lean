import LeanVerify.Invariants
namespace LeanVerify
theorem glial_cell_support_daemon_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : glial_cell_support_daemonMint st amt val = none := by
  simp [glial_cell_support_daemonMint, hLock]

theorem glial_cell_support_daemon_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * glial_cell_support_daemonUnitCostWei) : glial_cell_support_daemonMint st amt val = none := by
  unfold glial_cell_support_daemonMint
  simp [Nat.not_le_of_lt hUnder]

theorem glial_cell_support_daemon_zero_owner_rejected (st : ContractState) :
    glial_cell_support_daemonAcceptOwner st 0 = none := by
  simp [glial_cell_support_daemonAcceptOwner]
end LeanVerify
