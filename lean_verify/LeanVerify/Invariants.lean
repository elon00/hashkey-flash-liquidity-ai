import LeanVerify.Transitions
namespace LeanVerify
def hashkey_flash_liquidity_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_flash_liquidity_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
