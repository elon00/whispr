import LeanVerify.Invariants
namespace LeanVerify
theorem whispr_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : whisprMint st amt val = none := by
  simp [whisprMint, hLock]

theorem whispr_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * whisprUnitCostWei) : whisprMint st amt val = none := by
  unfold whisprMint
  simp [Nat.not_le_of_lt hUnder]

theorem whispr_zero_owner_rejected (st : ContractState) :
    whisprAcceptOwner st 0 = none := by
  simp [whisprAcceptOwner]
end LeanVerify
