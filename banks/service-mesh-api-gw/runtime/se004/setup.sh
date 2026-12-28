#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-api.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-api-ist | service-mesh-api-gw/se004)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: api
spec:
  hosts: [legacy-se004.invalid]
EOF
