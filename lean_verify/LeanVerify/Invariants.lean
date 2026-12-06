import LeanVerify.Transitions
namespace LeanVerify
def bepicolombo_mercury_ionSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bepicolombo_mercury_ionMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
