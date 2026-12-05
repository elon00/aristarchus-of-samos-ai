import LeanVerify.Transitions
namespace LeanVerify
def aristarchus_of_samos_aiCurvePrice (supply : Nat) : Nat :=
  aristarchus_of_samos_aiInitialPrice + aristarchus_of_samos_aiSlope * supply
end LeanVerify
