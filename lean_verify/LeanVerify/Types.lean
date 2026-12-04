-- Grounded in crestx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def crestxUnitCostWei : Nat := 1
def crestxMaxCap : Nat := 10000
def crestxDecimals : Nat := 9
inductive CrestxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
