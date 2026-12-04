import LeanVerify.Security
namespace LeanVerify
theorem palmx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : palmxMint st amt val = some st') :
    st'.totalSupply <= palmxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold palmxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem palmx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : palmxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold palmxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
