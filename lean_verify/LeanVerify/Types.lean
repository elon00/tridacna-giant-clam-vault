-- Grounded in tridacna-giant-clam-vault (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tridacna_giant_clam_vaultUnitCostWei : Nat := 100000
def tridacna_giant_clam_vaultMaxCap : Nat := 10000
def tridacna_giant_clam_vaultDecimals : Nat := 18
inductive TridacnaGiantClamVaultErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
