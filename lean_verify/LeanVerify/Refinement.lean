import LeanVerify.Correctness
namespace LeanVerify
def tridacna_giant_clam_vaultInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tridacna_giant_clam_vaultMint tridacna_giant_clam_vaultInit 2 (2 * tridacna_giant_clam_vaultUnitCostWei)).isSome = true := by decide
example : tridacna_giant_clam_vaultMint { tridacna_giant_clam_vaultInit with locked := 2 } 1 tridacna_giant_clam_vaultUnitCostWei = none := by decide
example : tridacna_giant_clam_vaultAcceptOwner tridacna_giant_clam_vaultInit 0 = none := by decide
end LeanVerify
