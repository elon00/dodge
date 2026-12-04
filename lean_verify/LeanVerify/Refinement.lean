import LeanVerify.Correctness
namespace LeanVerify
def dodgeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dodgeMint dodgeInit 2 (2 * dodgeUnitCostWei)).isSome = true := by decide
example : dodgeMint { dodgeInit with locked := 2 } 1 dodgeUnitCostWei = none := by decide
example : dodgeAcceptOwner dodgeInit 0 = none := by decide
end LeanVerify
