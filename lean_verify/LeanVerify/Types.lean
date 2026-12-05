-- Grounded in augurx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def augurx_lensUnitCostWei : Nat := 100000
def augurx_lensMaxCap : Nat := 10000
def augurx_lensDecimals : Nat := 18
inductive AugurxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
