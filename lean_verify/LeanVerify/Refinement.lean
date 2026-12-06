import LeanVerify.Correctness
namespace LeanVerify
def syukuro_manabe_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (syukuro_manabe_aiDisburse syukuro_manabe_aiInitReserve 7 200).isSome = true := by decide
example : syukuro_manabe_aiDisburse syukuro_manabe_aiInitReserve 9 200 = none := by decide
example : syukuro_manabe_aiDisburse syukuro_manabe_aiInitReserve 7 600 = none := by decide
end LeanVerify
