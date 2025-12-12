#!/bin/bash

echo "----- NETWORK CHECK $(date) -----" >> network_logs.txt

# Local IP
echo "Local IP:" >> network_logs.txt
ip -4 a | grep inet >> network_logs.txt

# Default gateway
echo "Default gateway:" >> network_logs.txt
ip route | grep default >> network_logs.txt

# Ping Google
echo "Ping test:" >> network_logs.txt
ping -c 2 8.8.8.8 >> network_logs.txt

# DNS resolution
echo "DNS test:" >> network_logs.txt
nslookup google.com | grep Address >> network_logs.txt

echo "----------------------------------" >> network_logs.txt
echo "Network check complete."
