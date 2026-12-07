-- Grounded in tyto-silent-hunter (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tyto_silent_hunterUnitCostWei : Nat := 100000
def tyto_silent_hunterMaxCap : Nat := 10000
def tyto_silent_hunterDecimals : Nat := 18
inductive TytoSilentHunterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
