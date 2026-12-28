#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-gw.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-gw-isti | service-mesh-api-gw/se046)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: gw
spec:
  hosts: [legacy-se046.invalid]
EOF
