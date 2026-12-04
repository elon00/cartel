-- Grounded in cartel (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cartelUnitCostWei : Nat := 1
def cartelMaxCap : Nat := 10000
def cartelDecimals : Nat := 9
inductive CartelErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
