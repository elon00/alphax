-- Grounded in alphax (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def alphaxUnitCostWei : Nat := 1
def alphaxMaxCap : Nat := 10000
def alphaxDecimals : Nat := 9
inductive AlphaxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
