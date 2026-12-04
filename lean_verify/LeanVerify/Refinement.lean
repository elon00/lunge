import LeanVerify.Correctness
namespace LeanVerify
def lungeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lungeMint lungeInit 2 (2 * lungeUnitCostWei)).isSome = true := by decide
example : lungeMint { lungeInit with locked := 2 } 1 lungeUnitCostWei = none := by decide
example : lungeAcceptOwner lungeInit 0 = none := by decide
end LeanVerify
