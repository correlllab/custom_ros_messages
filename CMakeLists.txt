cmake_minimum_required(VERSION 3.8)
project(custom_ros_messages)

find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(std_msgs REQUIRED)
find_package(sensor_msgs REQUIRED)
find_package(action_msgs REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(trajectory_msgs REQUIRED)


rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/Dummy.msg"            # add .msg files if any
  "msg/ArmGuardStatus.msg"  # golem_safety: the arm guard's checks
  "msg/ArmHold.msg"         # golem_safety: safety_node holds the arms
  "msg/ArmResume.msg"       # golem_safety: a controller asks it to let go
  "msg/Detection.msg"
  "msg/DetectionBundle.msg"
  "msg/MotorCmd.msg"
  "msg/MotorCmds.msg"
  "msg/MotorState.msg"
  "msg/MotorStates.msg"
  "msg/StringArray.msg"
  "srv/Query.srv"
  "srv/ResetBeliefs.srv"
  "srv/UpdateTrackedObject.srv"
  "srv/SetHandAngles.srv"
  "srv/UpdateBeliefs.srv"
  "srv/UR16BehaviorTrigger.srv"
  "srv/EthernetMotor.srv"
  "srv/ParkerGetPoseTrigger.srv"
  "srv/RemovePart.srv"
  "srv/GoHome.srv"
  "srv/GeminiQuery.srv"
  "srv/GeminiPoint.srv"
  "srv/SamSegment.srv"
  "srv/GraspGen.srv"
  "srv/SetHandPose.srv"
  "srv/PlanArmTrajectory.srv"  # golem_ompl's /plan_arm_trajectory
  "srv/Embed.srv"  # model_server's /embed
  "srv/MarkMemoryStale.srv"  # golem_object_memory's stale marks
  "srv/SavePlace.srv"  # golem_slam's /places/save
  "action/DualArm.action"
  "action/FrameTask.action"
  "action/GraspFrameTarget.action"  # the arm controller's /grasp_frame_target
  "action/NamedConfig.action"
  "action/HandAdaptiveForce.action"
  "action/ParkerGotoPose.action"
  "action/ScanBattery.action"
  "action/SkillCloseDoor.action"
  "action/SkillOpenDoor.action"
  "action/SkillCloseLid.action"
  "action/SkillOpenLid.action"
  "action/SkillNavigate.action"
  "action/SkillGrasp.action"
  "action/SkillPickPlace.action"
  "action/SkillPlace.action"
  "action/SkillStep.action"
  "action/SkillLocate.action"
  "action/SkillPress.action"
  "action/SkillSlideRack.action"
  "action/SkillTurnLever.action"
  "action/SkillTwistKnob.action"
  "action/SkillFrontierExplore.action"
  "action/SkillRetrieveMemory.action"
  DEPENDENCIES std_msgs sensor_msgs builtin_interfaces geometry_msgs trajectory_msgs
)

ament_package()
