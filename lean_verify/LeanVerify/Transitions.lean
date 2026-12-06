import LeanVerify.State
namespace LeanVerify
def bepicolombo_mercury_ionMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * bepicolombo_mercury_ionUnitCostWei then none
  else if st.totalSupply + amount > bepicolombo_mercury_ionMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def bepicolombo_mercury_ionAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
