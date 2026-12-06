import LeanVerify.Security
namespace LeanVerify
theorem sepia_cuttlefish_camouflage_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : sepia_cuttlefish_camouflageMint st amt val = some st') :
    st'.totalSupply <= sepia_cuttlefish_camouflageMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold sepia_cuttlefish_camouflageMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem sepia_cuttlefish_camouflage_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : sepia_cuttlefish_camouflageMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold sepia_cuttlefish_camouflageMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
