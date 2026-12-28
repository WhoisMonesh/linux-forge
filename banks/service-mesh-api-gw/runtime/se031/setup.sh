#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-edge.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-edge-is | service-mesh-api-gw/se031)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: edge
spec:
  hosts: [legacy-se031.invalid]
EOF
