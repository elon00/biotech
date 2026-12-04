import LeanVerify.Correctness
namespace LeanVerify
def biotechInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (biotechMint biotechInit 2 (2 * biotechUnitCostWei)).isSome = true := by decide
example : biotechMint { biotechInit with locked := 2 } 1 biotechUnitCostWei = none := by decide
example : biotechAcceptOwner biotechInit 0 = none := by decide
end LeanVerify
