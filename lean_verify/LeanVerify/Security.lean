import LeanVerify.Invariants
namespace LeanVerify
theorem palmx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : palmxMint st amt val = none := by
  simp [palmxMint, hLock]

theorem palmx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * palmxUnitCostWei) : palmxMint st amt val = none := by
  unfold palmxMint
  simp [Nat.not_le_of_lt hUnder]

theorem palmx_zero_owner_rejected (st : ContractState) :
    palmxAcceptOwner st 0 = none := by
  simp [palmxAcceptOwner]
end LeanVerify
