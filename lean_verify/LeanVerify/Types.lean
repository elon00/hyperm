-- Grounded in hyperm (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hypermUnitCostWei : Nat := 1
def hypermMaxCap : Nat := 10000
def hypermDecimals : Nat := 9
inductive HypermErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
