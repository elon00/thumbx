-- Grounded in thumbx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def thumbxUnitCostWei : Nat := 1
def thumbxMaxCap : Nat := 10000
def thumbxDecimals : Nat := 9
inductive ThumbxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
