-- Grounded in pulsar-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pulsar_runUnitCostWei : Nat := 100000
def pulsar_runMaxCap : Nat := 10000
def pulsar_runDecimals : Nat := 18
inductive PulsarRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
