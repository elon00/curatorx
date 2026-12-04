import LeanVerify.Security
namespace LeanVerify
theorem curatorx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : curatorxMint st amt val = some st') :
    st'.totalSupply <= curatorxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold curatorxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem curatorx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : curatorxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold curatorxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
