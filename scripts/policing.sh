#!/bin/bash
# Scenario 3: Traffic Policing (run on CLIENT VM)
sudo tc qdisc del dev enp0s3 ingress 2>/dev/null
sudo tc qdisc add dev enp0s3 ingress
sudo tc filter add dev enp0s3 parent ffff: protocol ip u32 match u32 0 0 police rate 3.5mbit burst 20k drop flowid :1
echo "Traffic policing applied: drop at 3.5mbit"
sudo tc qdisc show dev enp0s3
