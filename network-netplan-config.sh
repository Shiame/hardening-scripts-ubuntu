#!/bin/bash

if [ "$#" -ne 5 ]; then
  echo "Usage: $0 <interface> <ip_address/CIDR> <gateway> <dns1> <dns2>"
  exit 1
fi

INTERFACE="$1"
IPADDR="$2"
GATEWAY="$3"
DNS1="$4"
DNS2="$5"

cat <<EOF | sudo tee /etc/netplan/01-custom.yaml > /dev/null
network:
  version: 2
  renderer: networkd
  ethernets:
    $INTERFACE:
      addresses:
        - $IPADDR
      routes:
        - to: 0.0.0.0/0
          via: $GATEWAY
      nameservers:
        addresses: [$DNS1, $DNS2]
EOF

echo "[INFO] Applying Netplan configuration..."
sudo netplan apply
