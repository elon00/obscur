import LeanVerify.Invariants
namespace LeanVerify
theorem obscur_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : obscurMint st amt val = none := by
  simp [obscurMint, hLock]

theorem obscur_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * obscurUnitCostWei) : obscurMint st amt val = none := by
  unfold obscurMint
  simp [Nat.not_le_of_lt hUnder]

theorem obscur_zero_owner_rejected (st : ContractState) :
    obscurAcceptOwner st 0 = none := by
  simp [obscurAcceptOwner]
end LeanVerify
