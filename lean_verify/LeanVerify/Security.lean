import LeanVerify.Invariants
namespace LeanVerify
theorem pharmax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pharmaxMint st amt val = none := by
  simp [pharmaxMint, hLock]

theorem pharmax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pharmaxUnitCostWei) : pharmaxMint st amt val = none := by
  unfold pharmaxMint
  simp [Nat.not_le_of_lt hUnder]

theorem pharmax_zero_owner_rejected (st : ContractState) :
    pharmaxAcceptOwner st 0 = none := by
  simp [pharmaxAcceptOwner]
end LeanVerify
