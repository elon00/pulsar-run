import LeanVerify.Correctness
namespace LeanVerify
def pulsar_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pulsar_runMint pulsar_runInit 2 (2 * pulsar_runUnitCostWei)).isSome = true := by decide
example : pulsar_runMint { pulsar_runInit with locked := 2 } 1 pulsar_runUnitCostWei = none := by decide
example : pulsar_runAcceptOwner pulsar_runInit 0 = none := by decide
end LeanVerify
