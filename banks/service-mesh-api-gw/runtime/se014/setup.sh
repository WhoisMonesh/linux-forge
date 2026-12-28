#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-bus.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-bus-ist | service-mesh-api-gw/se014)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: bus
spec:
  hosts: [legacy-se014.invalid]
EOF
