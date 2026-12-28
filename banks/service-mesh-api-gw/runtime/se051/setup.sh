#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-idx.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-idx-ist | service-mesh-api-gw/se051)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: idx
spec:
  hosts: [legacy-se051.invalid]
EOF
