-- Grounded in lunge (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lungeUnitCostWei : Nat := 1
def lungeMaxCap : Nat := 10000
def lungeDecimals : Nat := 9
inductive LungeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
