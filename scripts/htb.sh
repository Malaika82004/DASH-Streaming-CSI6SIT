#!/bin/bash
# Scenario 2: Hierarchical Token Bucket
sudo tc qdisc del dev enp0s3 root 2>/dev/null
sudo tc qdisc add dev enp0s3 root handle 1: htb default 10
sudo tc class add dev enp0s3 parent 1: classid 1:10 htb rate 2.5mbit ceil 5mbit burst 20k
echo "HTB applied: rate 2.5mbit ceil 5mbit burst 20k"
sudo tc qdisc show dev enp0s3
sudo tc class show dev enp0s3
