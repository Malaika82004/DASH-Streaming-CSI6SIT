#!/bin/bash
# Scenario 1: Token Bucket Filter
sudo tc qdisc del dev enp0s3 root 2>/dev/null
sudo tc qdisc add dev enp0s3 root tbf rate 2.5mbit burst 20k latency 50ms
echo "TBF applied: rate 2.5mbit burst 20k latency 50ms"
sudo tc qdisc show dev enp0s3
