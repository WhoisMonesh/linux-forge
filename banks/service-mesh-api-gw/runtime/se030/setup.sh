#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-docs.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-docs-is | service-mesh-api-gw/se030)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: docs
spec:
  hosts: [legacy-se030.invalid]
EOF
