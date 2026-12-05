-- Grounded in whispr (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def whisprUnitCostWei : Nat := 100000
def whisprMaxCap : Nat := 10000
def whisprDecimals : Nat := 18
inductive WhisprErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
