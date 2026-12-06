import LeanVerify.Security
namespace LeanVerify
theorem bepicolombo_mercury_ion_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : bepicolombo_mercury_ionMint st amt val = some st') :
    st'.totalSupply <= bepicolombo_mercury_ionMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold bepicolombo_mercury_ionMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem bepicolombo_mercury_ion_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : bepicolombo_mercury_ionMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold bepicolombo_mercury_ionMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
