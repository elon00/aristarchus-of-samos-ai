import LeanVerify.Invariants
namespace LeanVerify
theorem aristarchus_of_samos_ai_curve_price_nonzero (supply : Nat) :
    aristarchus_of_samos_aiCurvePrice supply > 0 := by
  unfold aristarchus_of_samos_aiCurvePrice aristarchus_of_samos_aiInitialPrice
  omega

theorem aristarchus_of_samos_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : aristarchus_of_samos_aiDisburse st caller amt = none := by
  simp [aristarchus_of_samos_aiDisburse, hAuth]

theorem aristarchus_of_samos_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : aristarchus_of_samos_aiDisburse st caller amt = none := by
  unfold aristarchus_of_samos_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
