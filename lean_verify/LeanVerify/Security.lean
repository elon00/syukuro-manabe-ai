import LeanVerify.Invariants
namespace LeanVerify
theorem syukuro_manabe_ai_curve_price_nonzero (supply : Nat) :
    syukuro_manabe_aiCurvePrice supply > 0 := by
  unfold syukuro_manabe_aiCurvePrice syukuro_manabe_aiInitialPrice
  omega

theorem syukuro_manabe_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : syukuro_manabe_aiDisburse st caller amt = none := by
  simp [syukuro_manabe_aiDisburse, hAuth]

theorem syukuro_manabe_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : syukuro_manabe_aiDisburse st caller amt = none := by
  unfold syukuro_manabe_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
