import LeanVerify.Correctness
namespace LeanVerify
def hypermInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hypermMint hypermInit 2 (2 * hypermUnitCostWei)).isSome = true := by decide
example : hypermMint { hypermInit with locked := 2 } 1 hypermUnitCostWei = none := by decide
example : hypermAcceptOwner hypermInit 0 = none := by decide
end LeanVerify
