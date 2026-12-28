#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-cache.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-cache-i | service-mesh-api-gw/se015)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: cache
spec:
  hosts: [legacy-se015.invalid]
EOF
