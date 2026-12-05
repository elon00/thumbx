import LeanVerify.Invariants
namespace LeanVerify
theorem thumbx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : thumbxMint st amt val = none := by
  simp [thumbxMint, hLock]

theorem thumbx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * thumbxUnitCostWei) : thumbxMint st amt val = none := by
  unfold thumbxMint
  simp [Nat.not_le_of_lt hUnder]

theorem thumbx_zero_owner_rejected (st : ContractState) :
    thumbxAcceptOwner st 0 = none := by
  simp [thumbxAcceptOwner]
end LeanVerify
