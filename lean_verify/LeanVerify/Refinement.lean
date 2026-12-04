import LeanVerify.Correctness
namespace LeanVerify
def obscurInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (obscurMint obscurInit 2 (2 * obscurUnitCostWei)).isSome = true := by decide
example : obscurMint { obscurInit with locked := 2 } 1 obscurUnitCostWei = none := by decide
example : obscurAcceptOwner obscurInit 0 = none := by decide
end LeanVerify
