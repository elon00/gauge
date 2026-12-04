import LeanVerify.Correctness
namespace LeanVerify
def gaugeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gaugeMint gaugeInit 2 (2 * gaugeUnitCostWei)).isSome = true := by decide
example : gaugeMint { gaugeInit with locked := 2 } 1 gaugeUnitCostWei = none := by decide
example : gaugeAcceptOwner gaugeInit 0 = none := by decide
end LeanVerify
