import LeanVerify.Invariants
namespace LeanVerify
theorem biotech_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : biotechMint st amt val = none := by
  simp [biotechMint, hLock]

theorem biotech_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * biotechUnitCostWei) : biotechMint st amt val = none := by
  unfold biotechMint
  simp [Nat.not_le_of_lt hUnder]

theorem biotech_zero_owner_rejected (st : ContractState) :
    biotechAcceptOwner st 0 = none := by
  simp [biotechAcceptOwner]
end LeanVerify
