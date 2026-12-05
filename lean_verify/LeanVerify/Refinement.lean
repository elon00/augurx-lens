import LeanVerify.Correctness
namespace LeanVerify
def augurx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (augurx_lensMint augurx_lensInit 2 (2 * augurx_lensUnitCostWei)).isSome = true := by decide
example : augurx_lensMint { augurx_lensInit with locked := 2 } 1 augurx_lensUnitCostWei = none := by decide
example : augurx_lensAcceptOwner augurx_lensInit 0 = none := by decide
end LeanVerify
