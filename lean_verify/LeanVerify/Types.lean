-- Grounded in gauge (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gaugeUnitCostWei : Nat := 1
def gaugeMaxCap : Nat := 10000
def gaugeDecimals : Nat := 9
inductive GaugeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
