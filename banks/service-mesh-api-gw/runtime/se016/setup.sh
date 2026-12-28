#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-calc.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-calc-is | service-mesh-api-gw/se016)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: calc
spec:
  hosts: [legacy-se016.invalid]
EOF
