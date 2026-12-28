#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-bak.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-bak-ist | service-mesh-api-gw/se009)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: bak
spec:
  hosts: [legacy-se009.invalid]
EOF
