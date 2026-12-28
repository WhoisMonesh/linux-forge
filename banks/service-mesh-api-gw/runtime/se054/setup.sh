#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-inv.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-inv-ist | service-mesh-api-gw/se054)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: inv
spec:
  hosts: [legacy-se054.invalid]
EOF
