import LeanVerify.Correctness
namespace LeanVerify
def krypton_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (krypton_gateMint krypton_gateInit 2 (2 * krypton_gateUnitCostWei)).isSome = true := by decide
example : krypton_gateMint { krypton_gateInit with locked := 2 } 1 krypton_gateUnitCostWei = none := by decide
example : krypton_gateAcceptOwner krypton_gateInit 0 = none := by decide
end LeanVerify
