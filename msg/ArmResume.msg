# A controller to safety_node: let go of the arms, sent repeatedly while it has a new motion to run. safety_node lets
# go only when the guard sees no breach and the controller's arm commands match the held pose; ArmHold tells.

builtin_interfaces/Time stamp   # robot time
uint32 hold_id                  # ArmHold.hold_id of the hold to end; another number is ignored
