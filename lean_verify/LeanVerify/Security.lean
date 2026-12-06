import LeanVerify.Invariants
namespace LeanVerify
theorem tridacna_giant_clam_vault_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tridacna_giant_clam_vaultMint st amt val = none := by
  simp [tridacna_giant_clam_vaultMint, hLock]

theorem tridacna_giant_clam_vault_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tridacna_giant_clam_vaultUnitCostWei) : tridacna_giant_clam_vaultMint st amt val = none := by
  unfold tridacna_giant_clam_vaultMint
  simp [Nat.not_le_of_lt hUnder]

theorem tridacna_giant_clam_vault_zero_owner_rejected (st : ContractState) :
    tridacna_giant_clam_vaultAcceptOwner st 0 = none := by
  simp [tridacna_giant_clam_vaultAcceptOwner]
end LeanVerify
