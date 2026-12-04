import LeanVerify.Correctness
namespace LeanVerify
def cartelInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cartelMint cartelInit 2 (2 * cartelUnitCostWei)).isSome = true := by decide
example : cartelMint { cartelInit with locked := 2 } 1 cartelUnitCostWei = none := by decide
example : cartelAcceptOwner cartelInit 0 = none := by decide
end LeanVerify
