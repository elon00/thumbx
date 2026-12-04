import LeanVerify.Correctness
namespace LeanVerify
def thumbxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (thumbxMint thumbxInit 2 (2 * thumbxUnitCostWei)).isSome = true := by decide
example : thumbxMint { thumbxInit with locked := 2 } 1 thumbxUnitCostWei = none := by decide
example : thumbxAcceptOwner thumbxInit 0 = none := by decide
end LeanVerify
