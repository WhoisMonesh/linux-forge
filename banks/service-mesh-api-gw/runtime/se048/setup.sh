#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-hook.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-hook-is | service-mesh-api-gw/se048)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: hook
spec:
  hosts: [legacy-se048.invalid]
EOF
