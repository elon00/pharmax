import LeanVerify.Correctness
namespace LeanVerify
def pharmaxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pharmaxMint pharmaxInit 2 (2 * pharmaxUnitCostWei)).isSome = true := by decide
example : pharmaxMint { pharmaxInit with locked := 2 } 1 pharmaxUnitCostWei = none := by decide
example : pharmaxAcceptOwner pharmaxInit 0 = none := by decide
end LeanVerify
