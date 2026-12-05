-- Grounded in gasless-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gasless_gateUnitCostWei : Nat := 100000
def gasless_gateMaxCap : Nat := 10000
def gasless_gateDecimals : Nat := 18
inductive GaslessGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
