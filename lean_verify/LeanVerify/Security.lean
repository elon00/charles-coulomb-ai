import LeanVerify.Invariants
namespace LeanVerify
theorem charles_coulomb_ai_curve_price_nonzero (supply : Nat) :
    charles_coulomb_aiCurvePrice supply > 0 := by
  unfold charles_coulomb_aiCurvePrice charles_coulomb_aiInitialPrice
  omega

theorem charles_coulomb_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : charles_coulomb_aiDisburse st caller amt = none := by
  simp [charles_coulomb_aiDisburse, hAuth]

theorem charles_coulomb_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : charles_coulomb_aiDisburse st caller amt = none := by
  unfold charles_coulomb_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
