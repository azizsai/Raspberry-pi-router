# Raspberry Pi Wi-Fi Router

A simple project that transforms a Raspberry Pi into a Wi-Fi
router using Linux networking tools.

## Project Overview

The Raspberry Pi connects to an existing Wi-Fi network and
shares its Internet connection through a new wireless access point.

## Network Topology

Internet
   |
Infinix HOT 40
   |
wlan1 (Upstream Wi-Fi)
   |
Raspberry Pi
   |
wlan0 (Access Point: GCR)
   |
Wi-Fi Clients

## Network Configuration

| Interface | Role | IP Address |
|-----------|------|------------|
| wlan1 | Internet connection | DHCP |
| wlan0 | Wi-Fi access point | 10.0.0.1/24 |

DHCP range: 10.0.0.10 - 10.0.0.20

## Technologies

- Raspberry Pi OS
- Linux networking
- hostapd
- dnsmasq
- iptables
- IPv4 forwarding

## Features

- Wireless access point
- DHCP address allocation
- Internet connection sharing
- NAT and packet forwarding

## Configuration Files

- config/hostapd.conf
- config/dnsmasq.conf
- config/router-iptables.sh

## Security

The Wi-Fi password is replaced with a placeholder.
Do not publish real passwords, private keys, or personal data.

## Author

Cybersecurity student project