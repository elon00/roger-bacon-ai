import LeanVerify.Transitions
namespace LeanVerify
def roger_bacon_aiCurvePrice (supply : Nat) : Nat :=
  roger_bacon_aiInitialPrice + roger_bacon_aiSlope * supply
end LeanVerify
