import LeanVerify.Invariants
namespace LeanVerify
theorem alphax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : alphaxMint st amt val = none := by
  simp [alphaxMint, hLock]

theorem alphax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * alphaxUnitCostWei) : alphaxMint st amt val = none := by
  unfold alphaxMint
  simp [Nat.not_le_of_lt hUnder]

theorem alphax_zero_owner_rejected (st : ContractState) :
    alphaxAcceptOwner st 0 = none := by
  simp [alphaxAcceptOwner]
end LeanVerify
