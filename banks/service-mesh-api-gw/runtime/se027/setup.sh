#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-data.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-data-is | service-mesh-api-gw/se027)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: data
spec:
  hosts: [legacy-se027.invalid]
EOF
