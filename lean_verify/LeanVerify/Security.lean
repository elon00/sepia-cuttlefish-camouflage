import LeanVerify.Invariants
namespace LeanVerify
theorem sepia_cuttlefish_camouflage_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sepia_cuttlefish_camouflageMint st amt val = none := by
  simp [sepia_cuttlefish_camouflageMint, hLock]

theorem sepia_cuttlefish_camouflage_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sepia_cuttlefish_camouflageUnitCostWei) : sepia_cuttlefish_camouflageMint st amt val = none := by
  unfold sepia_cuttlefish_camouflageMint
  simp [Nat.not_le_of_lt hUnder]

theorem sepia_cuttlefish_camouflage_zero_owner_rejected (st : ContractState) :
    sepia_cuttlefish_camouflageAcceptOwner st 0 = none := by
  simp [sepia_cuttlefish_camouflageAcceptOwner]
end LeanVerify
