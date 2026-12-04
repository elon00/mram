import LeanVerify.Invariants
namespace LeanVerify
theorem mram_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mramMint st amt val = none := by
  simp [mramMint, hLock]

theorem mram_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mramUnitCostWei) : mramMint st amt val = none := by
  unfold mramMint
  simp [Nat.not_le_of_lt hUnder]

theorem mram_zero_owner_rejected (st : ContractState) :
    mramAcceptOwner st 0 = none := by
  simp [mramAcceptOwner]
end LeanVerify
