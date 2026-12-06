import LeanVerify.Security
namespace LeanVerify
theorem apus_swift_dispatcher_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : apus_swift_dispatcherMint st amt val = some st') :
    st'.totalSupply <= apus_swift_dispatcherMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold apus_swift_dispatcherMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem apus_swift_dispatcher_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : apus_swift_dispatcherMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold apus_swift_dispatcherMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
