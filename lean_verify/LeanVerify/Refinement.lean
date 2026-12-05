import LeanVerify.Correctness
namespace LeanVerify
def hashkey_flash_liquidity_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_flash_liquidity_aiMint hashkey_flash_liquidity_aiInit 2 (2 * hashkey_flash_liquidity_aiUnitCostWei)).isSome = true := by decide
example : hashkey_flash_liquidity_aiMint { hashkey_flash_liquidity_aiInit with locked := 2 } 1 hashkey_flash_liquidity_aiUnitCostWei = none := by decide
example : hashkey_flash_liquidity_aiAcceptOwner hashkey_flash_liquidity_aiInit 0 = none := by decide
end LeanVerify
