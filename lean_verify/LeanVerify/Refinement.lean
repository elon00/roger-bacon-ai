import LeanVerify.Correctness
namespace LeanVerify
def roger_bacon_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (roger_bacon_aiDisburse roger_bacon_aiInitReserve 7 200).isSome = true := by decide
example : roger_bacon_aiDisburse roger_bacon_aiInitReserve 9 200 = none := by decide
example : roger_bacon_aiDisburse roger_bacon_aiInitReserve 7 600 = none := by decide
end LeanVerify
