-- Grounded in slick (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def slickUnitCostWei : Nat := 1
def slickMaxCap : Nat := 10000
def slickDecimals : Nat := 9
inductive SlickErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
