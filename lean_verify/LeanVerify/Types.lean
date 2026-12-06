-- Grounded in khanijtrace-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def khanijtrace_aiQuotaCap : Nat := 10000
def khanijtrace_aiEpochUnit : Nat := 100000
inductive KhanijtraceAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
