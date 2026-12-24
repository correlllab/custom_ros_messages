# safety_node to the controllers: whether it holds the upper body, instead of relaying the controller's arm commands.
# The legs' commands always pass. A state, repeated at 50 Hz and sent on each change.

builtin_interfaces/Time stamp   # robot time
bool guard_alive                # the arm guard runs and its newest status is fresh
float32 status_age              # s of robot time since the /lowstate the newest status judged; -1 before the first
bool holding                    # the upper body is held, or still blends back to the controller's commands
uint32 hold_id                  # counts the holds from 1; 0 before the first. ArmResume names it
string reason                   # why it holds, or why the last ArmResume was refused, for people; else empty
# rad, the upper body's joints in the robot profile's order: the angles it holds; empty when it does not hold
float32[] position
