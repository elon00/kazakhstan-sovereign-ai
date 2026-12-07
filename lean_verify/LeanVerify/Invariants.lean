import LeanVerify.Transitions
namespace LeanVerify
def kazakhstan_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= kazakhstan_sovereign_aiQuotaCap
end LeanVerify
