import LeanVerify.Transitions
namespace LeanVerify
def syukuro_manabe_aiCurvePrice (supply : Nat) : Nat :=
  syukuro_manabe_aiInitialPrice + syukuro_manabe_aiSlope * supply
end LeanVerify
