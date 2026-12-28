#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-app.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-app-ist | service-mesh-api-gw/se005)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: app
spec:
  hosts: [legacy-se005.invalid]
EOF
