import LeanVerify.Invariants
namespace LeanVerify
theorem daox_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : daoxMint st amt val = none := by
  simp [daoxMint, hLock]

theorem daox_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * daoxUnitCostWei) : daoxMint st amt val = none := by
  unfold daoxMint
  simp [Nat.not_le_of_lt hUnder]

theorem daox_zero_owner_rejected (st : ContractState) :
    daoxAcceptOwner st 0 = none := by
  simp [daoxAcceptOwner]
end LeanVerify
