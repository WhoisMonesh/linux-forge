#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-cron.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-cron-is | service-mesh-api-gw/se026)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: cron
spec:
  hosts: [legacy-se026.invalid]
EOF
