#!/bin/bash

set -euo pipefail

echo "[INFO] Installing dependencies"

apt-get update
apt-get install -y curl ca-certificates

echo "[INFO] Installing K3s Server"

if ! command -v k3s >/dev/null 2>&1; then
    curl -sfL https://get.k3s.io | sh -s server \
        --node-ip="$NODE_IP"
else
    echo "[INFO] k2s is already installed"
fi

echo "[INFO] starting k3s"

systemctl enable --now k3s

echo "[INFO] Waiting for Kubernetes API"

k3s kubectl get --raw='/readyz'

echo "[INFO] Waiting for node to be ready"

k3s kubectl wait  \
    --for=condition=Ready \
    node --all \
    --timeout=180s

echo "[SUCCESS] K3s Server is ready"

k3s kubectl get nodes -o wide