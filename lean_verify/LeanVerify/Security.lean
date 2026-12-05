import LeanVerify.Invariants
namespace LeanVerify
theorem escapex_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : escapex_lensMint st amt val = none := by
  simp [escapex_lensMint, hLock]

theorem escapex_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * escapex_lensUnitCostWei) : escapex_lensMint st amt val = none := by
  unfold escapex_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem escapex_lens_zero_owner_rejected (st : ContractState) :
    escapex_lensAcceptOwner st 0 = none := by
  simp [escapex_lensAcceptOwner]
end LeanVerify
