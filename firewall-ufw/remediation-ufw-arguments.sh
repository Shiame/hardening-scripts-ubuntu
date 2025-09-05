#!/bin/bash


echo "[REMEDIATE] ==== Apply Firewall Configuration - UFW ====="

echo
echo "4.1.1 Install ufw if not present"
if ! dpkg-query -s ufw &>/dev/null; then
    apt update && apt install -y ufw
    echo "ufw installed"
else
    echo "ufw already installed"
fi

echo
echo "================================================="
echo "4.1.2 Remove iptables-persistent if installed"
if dpkg-query -s iptables-persistent &>/dev/null; then
    apt purge -y iptables-persistent
    echo "iptables-persistent removed"
else
    echo "iptables-persistent not installed"
fi

echo
echo "================================================="
echo "4.1.3 Enable and start ufw service"
systemctl unmask ufw.service
systemctl --now enable ufw.service
ufw enable
#Allow SSH
ufw allow 22

echo
echo "================================================="
echo "4.1.4 Configure loopback traffic"
ufw allow in on lo
ufw allow out on lo
ufw deny in from 127.0.0.0/8
ufw deny in from ::1

echo "================================================="
echo "Apply default deny policy"
ufw default deny incoming
ufw default deny outgoing
ufw default deny routed

echo
echo "================================================="
echo "4.1.5 Configure outbound/inboud connections"
echo "please configure the allowed ports you want ')"
for port in "$@"; do
  echo "allowing connections for port : $port ..."
  ufw allow "$port" 
  echo "port $port is allowed"
done

