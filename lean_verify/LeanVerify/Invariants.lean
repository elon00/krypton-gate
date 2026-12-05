import LeanVerify.Transitions
namespace LeanVerify
def krypton_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= krypton_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
