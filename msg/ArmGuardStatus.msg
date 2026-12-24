# golem_safety's arm guard to safety_node, once per check (100 Hz of robot time): whether an arm is about to touch the
# robot's own body, and what holds the arms where they are. A state, repeated: a lost message costs one period.
# safety_node ignores a status with a non-finite value or another number of joints, as if none had come.

builtin_interfaces/Time stamp   # robot time of the check
uint32 state_tick               # LowState.tick of the /lowstate it judged
bool breached                   # an arm is closing too fast to stop, seen in several checks in a row
string link_a                   # the pair that breached; empty without a breach
string link_b
float32 distance                # m, between the guard's shapes, which are thicker than the robot
float32 speed                   # m/s, how fast the pair closes
# N*m, the upper body's joints in the robot profile's order (the H1-2: torso, left arm, right arm): the motor torque
# that HOLDS the joints against gravity at the judged pose, in LowCmd.tau's sign
float32[] holding_tau
