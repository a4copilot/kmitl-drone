#!/bin/bash
echo -e "\e[1;34m==========================================\e[0m"
echo -e "\e[1;34m   KMITL DRONE PROJECT - TOPIC STATUS     \e[0m"
echo -e "\e[1;34m==========================================\e[0m"

L=$(rostopic list)
# Format: "topic|label"
T=(
    "/herix/bottom_cam/cam0/image_raw|Bottom Cam 0"
    "/herix/bottom_cam/cam1/image_raw|Bottom Cam 1"
    "/herix/front_cam/cam0/image_raw|Front Cam 0"
    "/herix/front_cam/cam1/image_raw|Front Cam 1"
    "/herix/payload_cam/cam0/image_raw|Payload Cam"
    "/herix/rear_cam/cam0/image_raw|Rear Cam 0"
    "/herix/rear_cam/cam1/image_raw|Rear Cam 1"
    "/viso/imu/data_raw|IMU Data Raw"
)

for i in "${T[@]}"; do
    t=${i%|*}; l=${i#*|}; printf "%-20s: " "$l"
    echo "$L" | grep -q "^$t$" && echo -e "\e[32m[FOUND]\e[0m" || echo -e "\e[31m[NOT FOUND]\e[0m"
done
echo -e "\e[1;34m==========================================\e[0m"
