import LeanVerify.Invariants
namespace LeanVerify
theorem dodge_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dodgeMint st amt val = none := by
  simp [dodgeMint, hLock]

theorem dodge_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dodgeUnitCostWei) : dodgeMint st amt val = none := by
  unfold dodgeMint
  simp [Nat.not_le_of_lt hUnder]

theorem dodge_zero_owner_rejected (st : ContractState) :
    dodgeAcceptOwner st 0 = none := by
  simp [dodgeAcceptOwner]
end LeanVerify
