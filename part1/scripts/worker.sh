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

# Wait for the K3s Server
echo "Waiting for K3s Server..."

READY=false

for ((i=0; i<60; i++)); do
    if curl -kfsS --max-time 3 "$K3S_URL/cacerts" > /dev/null 2>&1; then
        READY=true
        break
    fi

    sleep 5
done

if [ "$READY" != "true" ]; then
    echo "K3s Server is unreachable"
    exit 1
fi

echo "Installing K3s Agent"

# Install K3s
curl -sfL https://get.k3s.io | sh -s - agent \
    --node-ip="$NODE_IP" \
    --flannel-iface="$IFACE"