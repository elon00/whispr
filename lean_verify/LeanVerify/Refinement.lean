import LeanVerify.Correctness
namespace LeanVerify
def whisprInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (whisprMint whisprInit 2 (2 * whisprUnitCostWei)).isSome = true := by decide
example : whisprMint { whisprInit with locked := 2 } 1 whisprUnitCostWei = none := by decide
example : whisprAcceptOwner whisprInit 0 = none := by decide
end LeanVerify
