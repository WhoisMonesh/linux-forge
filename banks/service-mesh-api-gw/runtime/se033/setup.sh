#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-evt.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-evt-ist | service-mesh-api-gw/se033)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: evt
spec:
  hosts: [legacy-se033.invalid]
EOF
