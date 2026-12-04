-- Grounded in daox (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def daoxUnitCostWei : Nat := 1
def daoxMaxCap : Nat := 10000
def daoxDecimals : Nat := 9
inductive DaoxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
