import LeanVerify.Invariants
namespace LeanVerify
theorem roger_bacon_ai_curve_price_nonzero (supply : Nat) :
    roger_bacon_aiCurvePrice supply > 0 := by
  unfold roger_bacon_aiCurvePrice roger_bacon_aiInitialPrice
  omega

theorem roger_bacon_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : roger_bacon_aiDisburse st caller amt = none := by
  simp [roger_bacon_aiDisburse, hAuth]

theorem roger_bacon_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : roger_bacon_aiDisburse st caller amt = none := by
  unfold roger_bacon_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
