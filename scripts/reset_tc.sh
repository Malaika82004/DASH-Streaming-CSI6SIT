#!/bin/bash
# Reset all traffic control rules
sudo tc qdisc del dev enp0s3 root 2>/dev/null
sudo tc qdisc del dev enp0s3 ingress 2>/dev/null
echo "Traffic control rules cleared!"
