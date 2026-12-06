import LeanVerify.Invariants
namespace LeanVerify
theorem khanijtrace_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : khanijtrace_aiExecute st n c sig = none := by
  simp [khanijtrace_aiExecute, hP]

theorem khanijtrace_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    khanijtrace_aiExecute st n c false = none := by
  simp [khanijtrace_aiExecute]

theorem khanijtrace_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : khanijtrace_aiExecute st n c sig = none := by
  unfold khanijtrace_aiExecute
  rw [hSeen]
  simp
end LeanVerify
