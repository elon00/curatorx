import LeanVerify.Invariants
namespace LeanVerify
theorem curatorx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : curatorxMint st amt val = none := by
  simp [curatorxMint, hLock]

theorem curatorx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * curatorxUnitCostWei) : curatorxMint st amt val = none := by
  unfold curatorxMint
  simp [Nat.not_le_of_lt hUnder]

theorem curatorx_zero_owner_rejected (st : ContractState) :
    curatorxAcceptOwner st 0 = none := by
  simp [curatorxAcceptOwner]
end LeanVerify
