-- Grounded in dodge (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dodgeUnitCostWei : Nat := 1
def dodgeMaxCap : Nat := 10000
def dodgeDecimals : Nat := 9
inductive DodgeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
