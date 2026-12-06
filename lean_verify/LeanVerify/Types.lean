-- Grounded in apus-swift-dispatcher (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def apus_swift_dispatcherUnitCostWei : Nat := 100000
def apus_swift_dispatcherMaxCap : Nat := 10000
def apus_swift_dispatcherDecimals : Nat := 18
inductive ApusSwiftDispatcherErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
