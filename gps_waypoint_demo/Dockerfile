# noble-jazzy-ros base
FROM ros:jazzy-ros-base-noble

# install vim
RUN apt update && apt install --no-install-recommends -y \
	vim

# install nav2 core
RUN apt update && apt install --no-install-recommends -y \
	ros-jazzy-navigation2 \
	ros-jazzy-nav2-bringup

# install gps demo dependencies
RUN apt update && apt install --no-install-recommends -y \
	ros-jazzy-nav2-minimal-tb3* \
	ros-jazzy-robot-localization \
	ros-jazzy-teleop-twist-keyboard \
	ros-jazzy-mapviz \
	ros-jazzy-mapviz-plugins

# build mapviz
RUN apt update && apt install --no-install-recommends -y \
	libqt5opengl5-dev \
	libgl1-mesa-dev
	
RUN git clone https://github.com/swri-robotics/mapviz.git
WORKDIR /mapviz
RUN . /opt/ros/jazzy/setup.sh && colcon build

# install gazebo
RUN apt-get update && apt-get install --no-install-recommends -y \
	ros-jazzy-ros-gz	

# install cyclone
RUN apt-get update && apt-get install --no-install-recommends -y \
	ros-jazzy-rmw-cyclonedds-cpp

# setup gps demo files
RUN mkdir /gps_demo_ws
COPY nav2_gps_waypoint_follower_demo /gps_demo_ws/gps_tutorial
COPY turtlebot3_waffle_gps.urdf /opt/ros/jazzy/share/nav2_minimal_tb3_sim/urdf/turtlebot3_waffle_gps.urdf
COPY gz_waffle_gps.sdf.xacro /opt/ros/jazzy/share/nav2_minimal_tb3_sim/urdf/gz_waffle_gps.sdf.xacro
COPY spawn_tb3_gps.launch.py /opt/ros/jazzy/share/nav2_minimal_tb3_sim/launch/spawn_tb3_gps.launch.py
COPY turtlebot3_waffle_gps_bridge.yaml /opt/ros/jazzy/share/nav2_minimal_tb3_sim/configs/turtlebot3_waffle_gps_bridge.yaml
RUN mkdir /my_models
COPY sonoma_raceway /my_models/sonoma_raceway

# build gps demo files
WORKDIR /gps_demo_ws
RUN . /opt/ros/jazzy/setup.sh && colcon build
WORKDIR /

# default cmd
CMD ["bash"]

