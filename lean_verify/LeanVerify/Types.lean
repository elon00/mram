-- Grounded in mram (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mramUnitCostWei : Nat := 1
def mramMaxCap : Nat := 10000
def mramDecimals : Nat := 9
inductive MramErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
