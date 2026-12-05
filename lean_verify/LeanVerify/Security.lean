import LeanVerify.Invariants
namespace LeanVerify
theorem krypton_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : krypton_gateMint st amt val = none := by
  simp [krypton_gateMint, hLock]

theorem krypton_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * krypton_gateUnitCostWei) : krypton_gateMint st amt val = none := by
  unfold krypton_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem krypton_gate_zero_owner_rejected (st : ContractState) :
    krypton_gateAcceptOwner st 0 = none := by
  simp [krypton_gateAcceptOwner]
end LeanVerify
