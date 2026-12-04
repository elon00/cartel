import LeanVerify.Invariants
namespace LeanVerify
theorem cartel_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cartelMint st amt val = none := by
  simp [cartelMint, hLock]

theorem cartel_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cartelUnitCostWei) : cartelMint st amt val = none := by
  unfold cartelMint
  simp [Nat.not_le_of_lt hUnder]

theorem cartel_zero_owner_rejected (st : ContractState) :
    cartelAcceptOwner st 0 = none := by
  simp [cartelAcceptOwner]
end LeanVerify
