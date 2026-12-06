import LeanVerify.Correctness
namespace LeanVerify
def glial_cell_support_daemonInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (glial_cell_support_daemonMint glial_cell_support_daemonInit 2 (2 * glial_cell_support_daemonUnitCostWei)).isSome = true := by decide
example : glial_cell_support_daemonMint { glial_cell_support_daemonInit with locked := 2 } 1 glial_cell_support_daemonUnitCostWei = none := by decide
example : glial_cell_support_daemonAcceptOwner glial_cell_support_daemonInit 0 = none := by decide
end LeanVerify
