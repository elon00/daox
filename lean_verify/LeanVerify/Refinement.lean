import LeanVerify.Correctness
namespace LeanVerify
def daoxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (daoxMint daoxInit 2 (2 * daoxUnitCostWei)).isSome = true := by decide
example : daoxMint { daoxInit with locked := 2 } 1 daoxUnitCostWei = none := by decide
example : daoxAcceptOwner daoxInit 0 = none := by decide
end LeanVerify
