import LeanVerify.Correctness
namespace LeanVerify
def payxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (payxMint payxInit 2 (2 * payxUnitCostWei)).isSome = true := by decide
example : payxMint { payxInit with locked := 2 } 1 payxUnitCostWei = none := by decide
example : payxAcceptOwner payxInit 0 = none := by decide
end LeanVerify
