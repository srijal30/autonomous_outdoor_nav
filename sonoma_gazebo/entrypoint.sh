#! /usr/bin/bash

# source ros
source "/opt/ros/jazzy/setup.bash"

# link the downloaded sonoma raceway
export GZ_SIM_RESOURCE_PATH="/my_models:${GZ_SIM_RESOURCE_PATH}"
export GZ_SIM_SYSTEM_PLUGIN_PATH="/opt/ros/jazzy/opt/gz_sim_vendor/lib/gz-sim-8/plugins"

# link mapviz
source "/mapviz/install/setup.bash"

# setup environment
cd /gps_demo_ws
source "install/setup.bash"

# launch gazebo
ros2 launch nav2_gps_waypoint_follower_demo gazebo_gps_world.launch.py &

# launch localization
ros2 launch nav2_gps_waypoint_follower_demo dual_ekf_navsat.launch.py &

# wait for any of the above to exit
wait -n
exit $?