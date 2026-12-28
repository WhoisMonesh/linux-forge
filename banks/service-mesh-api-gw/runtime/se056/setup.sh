#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-key.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-key-ist | service-mesh-api-gw/se056)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: key
spec:
  hosts: [legacy-se056.invalid]
EOF
