#!/bin/bash
# DASH Streaming Setup Script
# CSI_6_SIT - Smart Internet Technologies

# Step 1: Install FFmpeg
sudo apt update
sudo apt install ffmpeg -y

# Step 2: Install Apache
sudo apt install apache2 -y
sudo a2enmod headers

# Step 3: Transcode videos
ffmpeg -y -i video1.mp4 -c:v libx264 -b:v 1500k -c:a aac -b:a 128k -vf scale=1920:1080 video1_1500k.mp4
ffmpeg -y -i video1.mp4 -c:v libx264 -b:v 2000k -c:a aac -b:a 128k -vf scale=1920:1080 video1_2000k.mp4
ffmpeg -y -i video1.mp4 -c:v libx264 -b:v 4000k -c:a aac -b:a 128k -vf scale=1920:1080 video1_4000k.mp4

# Step 4: Create DASH manifest
mkdir -p ~/dash/video1
ffmpeg -y \
-i video1_1500k.mp4 -i video1_2000k.mp4 -i video1_4000k.mp4 \
-f lavfi -i aevalsrc=0 \
-map 0:v -map 1:v -map 2:v -map 3:a \
-c:v libx264 -c:a aac \
-b:v:0 1500k -b:v:1 2000k -b:v:2 4000k \
-b:a:0 128k -t 31.88 \
-f dash -seg_duration 4 \
-use_template 1 -use_timeline 1 \
-adaptation_sets "id=0,streams=v id=1,streams=a" \
~/dash/video1/manifest.mpd

echo "Setup complete!"
