# golem_safety's estimate of the wrench the outside applies to one hand, from the arm's joint torques. A report: nothing
# may rely on it to stop the robot. A touch on the forearm is read as a wrench at the hand.

std_msgs/Header header          # stamp: robot time of the /lowstate; frame_id: the hand's grasp frame
geometry_msgs/Wrench wrench     # N, N*m: at frame_id's origin, in its axes; NaN when not valid
# of the wrench's error, row by row (fx, fy, fz, tx, ty, tz); NaN when not valid. The whole wrench is far less certain
# than its size along one known direction: golem_safety.hand_wrench.along() gives that one and its error
float64[36] covariance
bool valid
string reason                   # why it is not valid; empty when it is
