import LeanVerify.Security
namespace LeanVerify
theorem glial_cell_support_daemon_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : glial_cell_support_daemonMint st amt val = some st') :
    st'.totalSupply <= glial_cell_support_daemonMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold glial_cell_support_daemonMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem glial_cell_support_daemon_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : glial_cell_support_daemonMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold glial_cell_support_daemonMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
