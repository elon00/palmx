import LeanVerify.Correctness
namespace LeanVerify
def palmxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (palmxMint palmxInit 2 (2 * palmxUnitCostWei)).isSome = true := by decide
example : palmxMint { palmxInit with locked := 2 } 1 palmxUnitCostWei = none := by decide
example : palmxAcceptOwner palmxInit 0 = none := by decide
end LeanVerify
