import LeanVerify.Invariants
namespace LeanVerify
theorem crestx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : crestxMint st amt val = none := by
  simp [crestxMint, hLock]

theorem crestx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * crestxUnitCostWei) : crestxMint st amt val = none := by
  unfold crestxMint
  simp [Nat.not_le_of_lt hUnder]

theorem crestx_zero_owner_rejected (st : ContractState) :
    crestxAcceptOwner st 0 = none := by
  simp [crestxAcceptOwner]
end LeanVerify
