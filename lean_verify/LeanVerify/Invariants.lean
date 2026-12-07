import LeanVerify.Transitions
namespace LeanVerify
def tridacna_giant_clam_vaultSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tridacna_giant_clam_vaultMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
