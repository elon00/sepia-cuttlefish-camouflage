import LeanVerify.Transitions
namespace LeanVerify
def sepia_cuttlefish_camouflageSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sepia_cuttlefish_camouflageMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
