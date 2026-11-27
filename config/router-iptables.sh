#!/bin/bash

# Enable IPv4 forwarding
sudo sysctl -w net.ipv4.ip_forward=1

# NAT: share Internet from wlan1
sudo iptables -t nat -A POSTROUTING -o wlan1 -j MASQUERADE

# Allow established connections back to the AP
sudo iptables -A FORWARD -i wlan1 -o wlan0 \
  -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT

# Allow AP clients to reach the Internet
sudo iptables -A FORWARD -i wlan0 -o wlan1 -j ACCEPT