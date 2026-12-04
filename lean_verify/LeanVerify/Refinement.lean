import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_real_estateInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (qmoosa_real_estateExecute qmoosa_real_estateInitNode 101 5 true).isSome = true := by decide
example : qmoosa_real_estateExecute qmoosa_real_estateInitNode 101 5 false = none := by decide
example : qmoosa_real_estateExecute { qmoosa_real_estateInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
