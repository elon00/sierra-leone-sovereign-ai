import LeanVerify.Invariants
namespace LeanVerify
theorem sierra_leone_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : sierra_leone_sovereign_aiExecute st n c sig = none := by
  simp [sierra_leone_sovereign_aiExecute, hP]

theorem sierra_leone_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    sierra_leone_sovereign_aiExecute st n c false = none := by
  simp [sierra_leone_sovereign_aiExecute]

theorem sierra_leone_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : sierra_leone_sovereign_aiExecute st n c sig = none := by
  unfold sierra_leone_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
