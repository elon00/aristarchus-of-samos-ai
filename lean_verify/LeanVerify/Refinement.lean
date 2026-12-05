import LeanVerify.Correctness
namespace LeanVerify
def aristarchus_of_samos_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (aristarchus_of_samos_aiDisburse aristarchus_of_samos_aiInitReserve 7 200).isSome = true := by decide
example : aristarchus_of_samos_aiDisburse aristarchus_of_samos_aiInitReserve 9 200 = none := by decide
example : aristarchus_of_samos_aiDisburse aristarchus_of_samos_aiInitReserve 7 600 = none := by decide
end LeanVerify
