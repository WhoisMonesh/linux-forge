#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-blob.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-blob-is | service-mesh-api-gw/se012)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: blob
spec:
  hosts: [legacy-se012.invalid]
EOF
