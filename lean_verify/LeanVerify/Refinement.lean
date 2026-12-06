import LeanVerify.Correctness
namespace LeanVerify
def safex_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (safex_runMint safex_runInit 2 (2 * safex_runUnitCostWei)).isSome = true := by decide
example : safex_runMint { safex_runInit with locked := 2 } 1 safex_runUnitCostWei = none := by decide
example : safex_runAcceptOwner safex_runInit 0 = none := by decide
end LeanVerify
