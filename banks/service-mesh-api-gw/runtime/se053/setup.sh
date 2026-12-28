#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-ing.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-ing-ist | service-mesh-api-gw/se053)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: ing
spec:
  hosts: [legacy-se053.invalid]
EOF
