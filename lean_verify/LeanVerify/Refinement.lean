import LeanVerify.Correctness
namespace LeanVerify
def sepia_cuttlefish_camouflageInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sepia_cuttlefish_camouflageMint sepia_cuttlefish_camouflageInit 2 (2 * sepia_cuttlefish_camouflageUnitCostWei)).isSome = true := by decide
example : sepia_cuttlefish_camouflageMint { sepia_cuttlefish_camouflageInit with locked := 2 } 1 sepia_cuttlefish_camouflageUnitCostWei = none := by decide
example : sepia_cuttlefish_camouflageAcceptOwner sepia_cuttlefish_camouflageInit 0 = none := by decide
end LeanVerify
