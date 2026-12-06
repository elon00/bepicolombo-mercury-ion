-- Grounded in bepicolombo-mercury-ion (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bepicolombo_mercury_ionUnitCostWei : Nat := 100000
def bepicolombo_mercury_ionMaxCap : Nat := 10000
def bepicolombo_mercury_ionDecimals : Nat := 18
inductive BepicolomboMercuryIonErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
