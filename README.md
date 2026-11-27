# Raspberry Pi Wi-Fi Router

## 1. Project Overview

This project transforms a Raspberry Pi into a wireless router.

The Raspberry Pi connects to an existing Wi-Fi network and creates a new Wi-Fi access point. Other devices can connect to this access point and share the Internet connection.

This project is useful for learning Linux networking, wireless access points, DHCP, IP forwarding, and NAT.

## 2. Network Architecture

The Raspberry Pi uses two wireless interfaces:

- `wlan1`: Connects to the existing Wi-Fi network and provides Internet access.
- `wlan0`: Creates the new Wi-Fi access point named `GCR`.

Network flow:

Internet → Existing Wi-Fi → Raspberry Pi → GCR Wi-Fi → Client Devices

## 3. Requirements

- Raspberry Pi with Raspberry Pi OS
- Two Wi-Fi interfaces:
  - Built-in Wi-Fi
  - USB Wi-Fi adapter
- Internet connection
- Client device such as a laptop or smartphone

## 4. Network Configuration

| Interface | Role | IP Address |
|---|---|---|
| wlan1 | Internet connection | DHCP |
| wlan0 | Access point | 10.0.0.1/24 |

DHCP range: `10.0.0.10 - 10.0.0.20`

## 5. Installation and Configuration

### Step 1: Update the system

```bash
sudo apt update
sudo apt upgrade -y
```

### Step 2: Install required packages

```bash
sudo apt install hostapd dnsmasq iptables -y
```

### Step 3: Configure the access point

Edit the hostapd configuration:

```bash
sudo nano /etc/hostapd/hostapd.conf
```

Example configuration:

```ini
interface=wlan0
driver=nl80211
ssid=GCR
country_code=TN
hw_mode=g
channel=1
ieee80211n=1
wmm_enabled=1

wpa=2
wpa_passphrase=YOUR_WIFI_PASSWORD
wpa_key_mgmt=WPA-PSK
wpa_pairwise=CCMP
rsn_pairwise=CCMP
```

Replace `YOUR_WIFI_PASSWORD` with a secure password.

Configure hostapd to use this file:

```bash
sudo nano /etc/default/hostapd
```

Set:

```ini
DAEMON_CONF="/etc/hostapd/hostapd.conf"
```

### Step 4: Configure DHCP and DNS

Edit dnsmasq:

```bash
sudo nano /etc/dnsmasq.conf
```

Add:

```ini
interface=wlan0
bind-interfaces
no-resolv

dhcp-range=10.0.0.10,10.0.0.20,255.255.255.0,10h

server=8.8.8.8
server=8.8.4.4
```

### Step 5: Configure the access point IP address

Configure `wlan0` with:

```text
10.0.0.1/24
```

Make sure the interface is not managed as a Wi-Fi client by NetworkManager and that the static IP configuration is persistent.

### Step 6: Enable IP forwarding

Edit:

```bash
sudo nano /etc/sysctl.conf
```

Add or uncomment:

```ini
net.ipv4.ip_forward=1
```

Apply the configuration:

```bash
sudo sysctl -p
```

### Step 7: Configure NAT and forwarding

Share the Internet connection from `wlan1` to `wlan0`:

```bash
sudo iptables -t nat -A POSTROUTING -o wlan1 -j MASQUERADE

sudo iptables -A FORWARD -i wlan1 -o wlan0 \
  -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT

sudo iptables -A FORWARD -i wlan0 -o wlan1 -j ACCEPT
```

Save the firewall rules so they persist after reboot.

### Step 8: Start the services

```bash
sudo systemctl unmask hostapd
sudo systemctl enable hostapd dnsmasq
sudo systemctl restart hostapd
sudo systemctl restart dnsmasq
```

## 6. Testing

Check the access point:

```bash
iw dev wlan0 info
```

The interface should show:

```text
ssid GCR
type AP
```

Connect a laptop or smartphone to the `GCR` Wi-Fi network.

The client should receive an IP address between:

`10.0.0.10` and `10.0.0.20`

Test the connection:

```bash
ping 10.0.0.1
ping 8.8.8.8
ping google.com
```

If these tests succeed, the Raspberry Pi is working as a Wi-Fi router.

## 7. Repository Structure

```text
raspberry-pi-router/
├── config/
│   ├── hostapd.conf
│   ├── dnsmasq.conf
│   └── router-iptables.sh
├── docs/
├── scripts/
├── README.md
└── .gitignore
```

## 8. Technologies Used

- Raspberry Pi OS
- Linux
- hostapd
- dnsmasq
- iptables
- DHCP
- NAT
- IPv4 forwarding

## 9. Result

The Raspberry Pi successfully creates a Wi-Fi access point and shares an existing Internet connection with connected devices.

## 10. Security Notes

- Use a strong Wi-Fi password.
- Never publish real passwords or private keys.
- Review firewall rules before using the configuration on another network.
- The interface names and IP addresses may need to be adapted to the user's environment.

## Author

Cybersecurity student project
