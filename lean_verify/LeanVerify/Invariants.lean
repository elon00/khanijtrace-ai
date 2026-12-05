import LeanVerify.Transitions
namespace LeanVerify
def khanijtrace_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= khanijtrace_aiQuotaCap
end LeanVerify
