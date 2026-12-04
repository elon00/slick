import LeanVerify.Invariants
namespace LeanVerify
theorem slick_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : slickMint st amt val = none := by
  simp [slickMint, hLock]

theorem slick_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * slickUnitCostWei) : slickMint st amt val = none := by
  unfold slickMint
  simp [Nat.not_le_of_lt hUnder]

theorem slick_zero_owner_rejected (st : ContractState) :
    slickAcceptOwner st 0 = none := by
  simp [slickAcceptOwner]
end LeanVerify
