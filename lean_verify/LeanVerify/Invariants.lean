import LeanVerify.Transitions
namespace LeanVerify
def gasless_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gasless_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
