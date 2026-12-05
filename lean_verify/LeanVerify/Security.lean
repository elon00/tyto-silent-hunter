import LeanVerify.Invariants
namespace LeanVerify
theorem tyto_silent_hunter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tyto_silent_hunterMint st amt val = none := by
  simp [tyto_silent_hunterMint, hLock]

theorem tyto_silent_hunter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tyto_silent_hunterUnitCostWei) : tyto_silent_hunterMint st amt val = none := by
  unfold tyto_silent_hunterMint
  simp [Nat.not_le_of_lt hUnder]

theorem tyto_silent_hunter_zero_owner_rejected (st : ContractState) :
    tyto_silent_hunterAcceptOwner st 0 = none := by
  simp [tyto_silent_hunterAcceptOwner]
end LeanVerify
