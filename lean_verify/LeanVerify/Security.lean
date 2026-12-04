import LeanVerify.Invariants
namespace LeanVerify
theorem gauge_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gaugeMint st amt val = none := by
  simp [gaugeMint, hLock]

theorem gauge_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gaugeUnitCostWei) : gaugeMint st amt val = none := by
  unfold gaugeMint
  simp [Nat.not_le_of_lt hUnder]

theorem gauge_zero_owner_rejected (st : ContractState) :
    gaugeAcceptOwner st 0 = none := by
  simp [gaugeAcceptOwner]
end LeanVerify
