-- Grounded in biotech (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def biotechUnitCostWei : Nat := 1
def biotechMaxCap : Nat := 10000
def biotechDecimals : Nat := 9
inductive BiotechErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
