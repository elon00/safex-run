-- Grounded in safex-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def safex_runUnitCostWei : Nat := 100000
def safex_runMaxCap : Nat := 10000
def safex_runDecimals : Nat := 18
inductive SafexRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
