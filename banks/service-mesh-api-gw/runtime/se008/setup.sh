#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-auto.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-auto-is | service-mesh-api-gw/se008)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: auto
spec:
  hosts: [legacy-se008.invalid]
EOF
