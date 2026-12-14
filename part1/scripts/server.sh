#!/usr/bin/env bash

set -euo pipefail

# Install dependencies
apt-get update
apt-get install -y curl ca-certificates

# Identify the private network interface
IFACE=$(ip -o -4 addr show | awk -v ip="$NODE_IP" '
{
    split($4, address, "/")
    if (address[1] == ip)
        print $2
}')

if [ -z "$IFACE" ]; then
    echo "Private network interface not found"
    exit 1
fi

echo "Installing K3s Server"
echo "Node IP: $NODE_IP"
echo "Network interface: $IFACE"

# Install K3s
curl -sfL https://get.k3s.io | sh -s - server \
    --node-ip="$NODE_IP" \
    --flannel-iface="$IFACE" \
    --tls-san="$NODE_IP" \
    --disable=traefik \
    --disable=servicelb \
    --disable=metrics-server