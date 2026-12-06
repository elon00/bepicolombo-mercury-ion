import LeanVerify.Correctness
namespace LeanVerify
def bepicolombo_mercury_ionInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bepicolombo_mercury_ionMint bepicolombo_mercury_ionInit 2 (2 * bepicolombo_mercury_ionUnitCostWei)).isSome = true := by decide
example : bepicolombo_mercury_ionMint { bepicolombo_mercury_ionInit with locked := 2 } 1 bepicolombo_mercury_ionUnitCostWei = none := by decide
example : bepicolombo_mercury_ionAcceptOwner bepicolombo_mercury_ionInit 0 = none := by decide
end LeanVerify
