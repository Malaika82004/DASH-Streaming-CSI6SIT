# DASH Video Streaming Experiment
## CSI_6_SIT - Smart Internet Technologies | LSBU

## Project Overview
This project implements an end-to-end DASH (Dynamic Adaptive Streaming over HTTP) video streaming testbed to evaluate the impact of network traffic shaping and policing on perceived video quality (QoE).

## System Requirements
- Ubuntu Server 24.04 LTS
- FFmpeg 6.1.1+
- Apache HTTP Server 2.4
- iPerf3
- Linux iproute2 (tc)
- VirtualBox 7.x (two VMs)

## Network Setup
| VM | Role | IP Address |
|---|---|---|
| DASH-Server | Media origin server | 192.168.1.100 |
| DASH-Client | Streaming client | 192.168.1.102 |

## Installation and Deployment

### Step 1: Clone the repository
git clone https://github.com/Malaika82004/DASH-Streaming-CSI6SIT.git
cd DASH-Streaming-CSI6SIT

### Step 2: Install dependencies
sudo apt update
sudo apt install ffmpeg apache2 iperf3 -y
sudo a2enmod headers
sudo systemctl restart apache2

### Step 3: Run setup script
chmod +x scripts/setup.sh
./scripts/setup.sh

### Step 4: Deploy DASH content to web server
sudo cp -r dash-content/video1 /var/www/html/
sudo cp -r dash-content/video2 /var/www/html/
sudo systemctl restart apache2

### Step 5: Play the stream
Open browser and navigate to:
https://reference.dashif.org/dash.js/latest/samples/dash-if-reference-player/index.html

Enter stream URL in the player:
http://SERVER-IP/video1/manifest.mpd

## Traffic Control Scenarios

### Scenario 1: Token Bucket Filter (TBF)
chmod +x scripts/tbf.sh
sudo ./scripts/tbf.sh

### Scenario 2: Hierarchical Token Bucket (HTB)
chmod +x scripts/htb.sh
sudo ./scripts/htb.sh

### Scenario 3: Traffic Policing on Client VM
chmod +x scripts/policing.sh
sudo ./scripts/policing.sh

### Reset all Traffic Control Rules
chmod +x scripts/reset_tc.sh
sudo ./scripts/reset_tc.sh

## Project Structure
DASH-Streaming-CSI6SIT/
├── README.md
├── scripts/
│   ├── setup.sh
│   ├── tbf.sh
│   ├── htb.sh
│   ├── policing.sh
│   └── reset_tc.sh
├── dash-content/
│   ├── video1/
│   │   ├── manifest.mpd
│   │   └── segments (.m4s files)
│   └── video2/
│       ├── manifest.mpd
│       └── segments (.m4s files)
└── docs/

## MOS Results Summary
| Scenario | Bitrate Selected | Dropped Frames | MOS Score |
|---|---|---|---|
| Baseline (no shaping) | 4000 kbps | 0 | 4.5/5.0 |
| TBF 2.5 Mbps | 4000 kbps | 0 | 4.0/5.0 |
| HTB 2.5-5 Mbps | 4000 kbps | 0 | 4.5/5.0 |
| Policing 3.5 Mbps | 4000 kbps | 0 | 3.5/5.0 |

## Tools Used
- FFmpeg 6.1.1 - Video transcoding and DASH manifest generation
- Apache HTTP Server 2.4 - DASH content delivery
- DASH Industry Forum Reference Player 5.1.1 - Client playback
- iPerf3 - Network throughput testing
- Linux tc (iproute2) - Traffic shaping and policing

## Author
- GitHub: Malaika82004
- Module: CSI_6_SIT Smart Internet Technologies
- Institution: London South Bank University
