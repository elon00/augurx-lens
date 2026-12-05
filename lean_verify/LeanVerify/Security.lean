import LeanVerify.Invariants
namespace LeanVerify
theorem augurx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : augurx_lensMint st amt val = none := by
  simp [augurx_lensMint, hLock]

theorem augurx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * augurx_lensUnitCostWei) : augurx_lensMint st amt val = none := by
  unfold augurx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem augurx_lens_zero_owner_rejected (st : ContractState) :
    augurx_lensAcceptOwner st 0 = none := by
  simp [augurx_lensAcceptOwner]
end LeanVerify
