import LeanVerify.Transitions
namespace LeanVerify
def sierra_leone_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= sierra_leone_sovereign_aiQuotaCap
end LeanVerify
