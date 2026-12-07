import LeanVerify.Correctness
namespace LeanVerify
def apus_swift_dispatcherInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (apus_swift_dispatcherMint apus_swift_dispatcherInit 2 (2 * apus_swift_dispatcherUnitCostWei)).isSome = true := by decide
example : apus_swift_dispatcherMint { apus_swift_dispatcherInit with locked := 2 } 1 apus_swift_dispatcherUnitCostWei = none := by decide
example : apus_swift_dispatcherAcceptOwner apus_swift_dispatcherInit 0 = none := by decide
end LeanVerify
