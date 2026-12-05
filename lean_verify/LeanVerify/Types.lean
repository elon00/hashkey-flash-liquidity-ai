-- Grounded in hashkey-flash-liquidity-ai (contracts/HKFLASHProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_flash_liquidity_aiUnitCostWei : Nat := 100000
def hashkey_flash_liquidity_aiMaxCap : Nat := 10000
def hashkey_flash_liquidity_aiDecimals : Nat := 9
inductive HashkeyFlashLiquidityAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
