import LeanVerify.Correctness
namespace LeanVerify
def slickInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (slickMint slickInit 2 (2 * slickUnitCostWei)).isSome = true := by decide
example : slickMint { slickInit with locked := 2 } 1 slickUnitCostWei = none := by decide
example : slickAcceptOwner slickInit 0 = none := by decide
end LeanVerify
