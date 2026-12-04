-- Grounded in palmx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def palmxUnitCostWei : Nat := 1
def palmxMaxCap : Nat := 10000
def palmxDecimals : Nat := 9
inductive PalmxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
