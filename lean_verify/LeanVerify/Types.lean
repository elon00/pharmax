-- Grounded in pharmax (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pharmaxUnitCostWei : Nat := 1
def pharmaxMaxCap : Nat := 10000
def pharmaxDecimals : Nat := 9
inductive PharmaxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
