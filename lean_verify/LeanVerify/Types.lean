-- Grounded in obscur (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def obscurUnitCostWei : Nat := 1
def obscurMaxCap : Nat := 10000
def obscurDecimals : Nat := 9
inductive ObscurErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
