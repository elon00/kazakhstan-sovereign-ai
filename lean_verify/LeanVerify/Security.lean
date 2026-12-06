import LeanVerify.Invariants
namespace LeanVerify
theorem kazakhstan_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : kazakhstan_sovereign_aiExecute st n c sig = none := by
  simp [kazakhstan_sovereign_aiExecute, hP]

theorem kazakhstan_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    kazakhstan_sovereign_aiExecute st n c false = none := by
  simp [kazakhstan_sovereign_aiExecute]

theorem kazakhstan_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : kazakhstan_sovereign_aiExecute st n c sig = none := by
  unfold kazakhstan_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
