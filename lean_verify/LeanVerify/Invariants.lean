import LeanVerify.Transitions
namespace LeanVerify
def glial_cell_support_daemonSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= glial_cell_support_daemonMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
