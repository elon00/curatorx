-- Grounded in curatorx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def curatorxUnitCostWei : Nat := 100000
def curatorxMaxCap : Nat := 10000
def curatorxDecimals : Nat := 18
inductive CuratorxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
