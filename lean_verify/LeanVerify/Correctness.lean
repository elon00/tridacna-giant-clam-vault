import LeanVerify.Security
namespace LeanVerify
theorem tridacna_giant_clam_vault_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : tridacna_giant_clam_vaultMint st amt val = some st') :
    st'.totalSupply <= tridacna_giant_clam_vaultMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold tridacna_giant_clam_vaultMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem tridacna_giant_clam_vault_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : tridacna_giant_clam_vaultMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold tridacna_giant_clam_vaultMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
