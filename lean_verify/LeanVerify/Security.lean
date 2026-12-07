import LeanVerify.Invariants
namespace LeanVerify
theorem apus_swift_dispatcher_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : apus_swift_dispatcherMint st amt val = none := by
  simp [apus_swift_dispatcherMint, hLock]

theorem apus_swift_dispatcher_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * apus_swift_dispatcherUnitCostWei) : apus_swift_dispatcherMint st amt val = none := by
  unfold apus_swift_dispatcherMint
  simp [Nat.not_le_of_lt hUnder]

theorem apus_swift_dispatcher_zero_owner_rejected (st : ContractState) :
    apus_swift_dispatcherAcceptOwner st 0 = none := by
  simp [apus_swift_dispatcherAcceptOwner]
end LeanVerify
