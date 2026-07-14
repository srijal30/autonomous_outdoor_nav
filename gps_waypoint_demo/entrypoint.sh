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

# return control to next user command
exec "$@"