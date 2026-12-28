#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-core.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-core-is | service-mesh-api-gw/se024)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: core
spec:
  hosts: [legacy-se024.invalid]
EOF
