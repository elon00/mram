import LeanVerify.Correctness
namespace LeanVerify
def mramInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mramMint mramInit 2 (2 * mramUnitCostWei)).isSome = true := by decide
example : mramMint { mramInit with locked := 2 } 1 mramUnitCostWei = none := by decide
example : mramAcceptOwner mramInit 0 = none := by decide
end LeanVerify
