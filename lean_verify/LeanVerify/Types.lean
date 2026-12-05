-- Grounded in escapex-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def escapex_lensUnitCostWei : Nat := 100000
def escapex_lensMaxCap : Nat := 10000
def escapex_lensDecimals : Nat := 18
inductive EscapexLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
