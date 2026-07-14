# noble-jazzy-ros base
FROM gps_waypoint_demo:latest

# setup + run entrypoint
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

CMD ["/entrypoint.sh"]