import LeanVerify.Correctness
namespace LeanVerify
def replix_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (replix_runMint replix_runInit 2 (2 * replix_runUnitCostWei)).isSome = true := by decide
example : replix_runMint { replix_runInit with locked := 2 } 1 replix_runUnitCostWei = none := by decide
example : replix_runAcceptOwner replix_runInit 0 = none := by decide
end LeanVerify
