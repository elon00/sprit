-- Grounded in sprit (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spritUnitCostWei : Nat := 1
def spritMaxCap : Nat := 10000
def spritDecimals : Nat := 9
inductive SpritErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
