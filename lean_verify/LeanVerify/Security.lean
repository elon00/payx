import LeanVerify.Invariants
namespace LeanVerify
theorem payx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : payxMint st amt val = none := by
  simp [payxMint, hLock]

theorem payx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * payxUnitCostWei) : payxMint st amt val = none := by
  unfold payxMint
  simp [Nat.not_le_of_lt hUnder]

theorem payx_zero_owner_rejected (st : ContractState) :
    payxAcceptOwner st 0 = none := by
  simp [payxAcceptOwner]
end LeanVerify
