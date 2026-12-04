-- Grounded in qmoosa-real-estate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, canisters/caffeine_engine/agent.mo)
namespace LeanVerify
def qmoosa_real_estateQuotaCap : Nat := 10000
def qmoosa_real_estateEpochUnit : Nat := 100000
inductive QmoosaRealEstateStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
