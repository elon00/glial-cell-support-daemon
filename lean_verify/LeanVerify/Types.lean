-- Grounded in glial-cell-support-daemon (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def glial_cell_support_daemonUnitCostWei : Nat := 100000
def glial_cell_support_daemonMaxCap : Nat := 10000
def glial_cell_support_daemonDecimals : Nat := 18
inductive GlialCellSupportDaemonErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
