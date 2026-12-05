import LeanVerify.Correctness
namespace LeanVerify
def charles_coulomb_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (charles_coulomb_aiDisburse charles_coulomb_aiInitReserve 7 200).isSome = true := by decide
example : charles_coulomb_aiDisburse charles_coulomb_aiInitReserve 9 200 = none := by decide
example : charles_coulomb_aiDisburse charles_coulomb_aiInitReserve 7 600 = none := by decide
end LeanVerify
