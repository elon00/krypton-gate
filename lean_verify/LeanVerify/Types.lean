-- Grounded in krypton-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def krypton_gateUnitCostWei : Nat := 100000
def krypton_gateMaxCap : Nat := 10000
def krypton_gateDecimals : Nat := 18
inductive KryptonGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
