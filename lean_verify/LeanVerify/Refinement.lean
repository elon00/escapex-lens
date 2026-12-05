import LeanVerify.Correctness
namespace LeanVerify
def escapex_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (escapex_lensMint escapex_lensInit 2 (2 * escapex_lensUnitCostWei)).isSome = true := by decide
example : escapex_lensMint { escapex_lensInit with locked := 2 } 1 escapex_lensUnitCostWei = none := by decide
example : escapex_lensAcceptOwner escapex_lensInit 0 = none := by decide
end LeanVerify
