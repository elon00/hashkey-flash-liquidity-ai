import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_flash_liquidity_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_flash_liquidity_aiMint st amt val = none := by
  simp [hashkey_flash_liquidity_aiMint, hLock]

theorem hashkey_flash_liquidity_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_flash_liquidity_aiUnitCostWei) : hashkey_flash_liquidity_aiMint st amt val = none := by
  unfold hashkey_flash_liquidity_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_flash_liquidity_ai_zero_owner_rejected (st : ContractState) :
    hashkey_flash_liquidity_aiAcceptOwner st 0 = none := by
  simp [hashkey_flash_liquidity_aiAcceptOwner]
end LeanVerify
