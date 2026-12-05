import LeanVerify.Invariants
namespace LeanVerify
theorem sprit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spritMint st amt val = none := by
  simp [spritMint, hLock]

theorem sprit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spritUnitCostWei) : spritMint st amt val = none := by
  unfold spritMint
  simp [Nat.not_le_of_lt hUnder]

theorem sprit_zero_owner_rejected (st : ContractState) :
    spritAcceptOwner st 0 = none := by
  simp [spritAcceptOwner]
end LeanVerify
