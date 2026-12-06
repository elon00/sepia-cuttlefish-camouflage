-- Grounded in sepia-cuttlefish-camouflage (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sepia_cuttlefish_camouflageUnitCostWei : Nat := 100000
def sepia_cuttlefish_camouflageMaxCap : Nat := 10000
def sepia_cuttlefish_camouflageDecimals : Nat := 18
inductive SepiaCuttlefishCamouflageErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
