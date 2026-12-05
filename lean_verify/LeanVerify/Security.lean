import LeanVerify.Invariants
namespace LeanVerify
theorem gasless_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gasless_gateMint st amt val = none := by
  simp [gasless_gateMint, hLock]

theorem gasless_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gasless_gateUnitCostWei) : gasless_gateMint st amt val = none := by
  unfold gasless_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem gasless_gate_zero_owner_rejected (st : ContractState) :
    gasless_gateAcceptOwner st 0 = none := by
  simp [gasless_gateAcceptOwner]
end LeanVerify
