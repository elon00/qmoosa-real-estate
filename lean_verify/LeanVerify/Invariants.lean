import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_real_estateWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= qmoosa_real_estateQuotaCap
end LeanVerify
