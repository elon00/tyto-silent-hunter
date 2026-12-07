import LeanVerify.Correctness
namespace LeanVerify
def tyto_silent_hunterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tyto_silent_hunterMint tyto_silent_hunterInit 2 (2 * tyto_silent_hunterUnitCostWei)).isSome = true := by decide
example : tyto_silent_hunterMint { tyto_silent_hunterInit with locked := 2 } 1 tyto_silent_hunterUnitCostWei = none := by decide
example : tyto_silent_hunterAcceptOwner tyto_silent_hunterInit 0 = none := by decide
end LeanVerify
