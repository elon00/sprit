import LeanVerify.Correctness
namespace LeanVerify
def spritInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spritMint spritInit 2 (2 * spritUnitCostWei)).isSome = true := by decide
example : spritMint { spritInit with locked := 2 } 1 spritUnitCostWei = none := by decide
example : spritAcceptOwner spritInit 0 = none := by decide
end LeanVerify
