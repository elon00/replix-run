-- Grounded in replix-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def replix_runUnitCostWei : Nat := 100000
def replix_runMaxCap : Nat := 10000
def replix_runDecimals : Nat := 18
inductive ReplixRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
