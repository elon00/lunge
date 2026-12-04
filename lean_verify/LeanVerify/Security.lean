import LeanVerify.Invariants
namespace LeanVerify
theorem lunge_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lungeMint st amt val = none := by
  simp [lungeMint, hLock]

theorem lunge_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lungeUnitCostWei) : lungeMint st amt val = none := by
  unfold lungeMint
  simp [Nat.not_le_of_lt hUnder]

theorem lunge_zero_owner_rejected (st : ContractState) :
    lungeAcceptOwner st 0 = none := by
  simp [lungeAcceptOwner]
end LeanVerify
