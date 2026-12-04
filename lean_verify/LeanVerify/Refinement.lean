import LeanVerify.Correctness
namespace LeanVerify
def alphaxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (alphaxMint alphaxInit 2 (2 * alphaxUnitCostWei)).isSome = true := by decide
example : alphaxMint { alphaxInit with locked := 2 } 1 alphaxUnitCostWei = none := by decide
example : alphaxAcceptOwner alphaxInit 0 = none := by decide
end LeanVerify
