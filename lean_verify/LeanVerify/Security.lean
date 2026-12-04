import LeanVerify.Invariants
namespace LeanVerify
theorem hyperm_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hypermMint st amt val = none := by
  simp [hypermMint, hLock]

theorem hyperm_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hypermUnitCostWei) : hypermMint st amt val = none := by
  unfold hypermMint
  simp [Nat.not_le_of_lt hUnder]

theorem hyperm_zero_owner_rejected (st : ContractState) :
    hypermAcceptOwner st 0 = none := by
  simp [hypermAcceptOwner]
end LeanVerify
