import LeanVerify.Correctness
namespace LeanVerify
def curatorxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (curatorxMint curatorxInit 2 (2 * curatorxUnitCostWei)).isSome = true := by decide
example : curatorxMint { curatorxInit with locked := 2 } 1 curatorxUnitCostWei = none := by decide
example : curatorxAcceptOwner curatorxInit 0 = none := by decide
end LeanVerify
