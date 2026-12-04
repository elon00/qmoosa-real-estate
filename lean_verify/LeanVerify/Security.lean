import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_real_estate_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : qmoosa_real_estateExecute st n c sig = none := by
  simp [qmoosa_real_estateExecute, hP]

theorem qmoosa_real_estate_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    qmoosa_real_estateExecute st n c false = none := by
  simp [qmoosa_real_estateExecute]

theorem qmoosa_real_estate_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : qmoosa_real_estateExecute st n c sig = none := by
  unfold qmoosa_real_estateExecute
  rw [hSeen]
  simp
end LeanVerify
