#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-flow.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-flow-is | service-mesh-api-gw/se039)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: flow
spec:
  hosts: [legacy-se039.invalid]
EOF
