#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-flag.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-flag-is | service-mesh-api-gw/se038)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: flag
spec:
  hosts: [legacy-se038.invalid]
EOF
