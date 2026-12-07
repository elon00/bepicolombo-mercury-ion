import LeanVerify.Invariants
namespace LeanVerify
theorem bepicolombo_mercury_ion_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bepicolombo_mercury_ionMint st amt val = none := by
  simp [bepicolombo_mercury_ionMint, hLock]

theorem bepicolombo_mercury_ion_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bepicolombo_mercury_ionUnitCostWei) : bepicolombo_mercury_ionMint st amt val = none := by
  unfold bepicolombo_mercury_ionMint
  simp [Nat.not_le_of_lt hUnder]

theorem bepicolombo_mercury_ion_zero_owner_rejected (st : ContractState) :
    bepicolombo_mercury_ionAcceptOwner st 0 = none := by
  simp [bepicolombo_mercury_ionAcceptOwner]
end LeanVerify
