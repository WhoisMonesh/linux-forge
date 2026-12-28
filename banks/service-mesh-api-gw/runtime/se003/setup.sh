#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-alert.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-alert-i | service-mesh-api-gw/se003)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: alert
spec:
  hosts: [legacy-se003.invalid]
EOF
