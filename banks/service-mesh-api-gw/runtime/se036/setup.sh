#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-file.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-file-is | service-mesh-api-gw/se036)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: file
spec:
  hosts: [legacy-se036.invalid]
EOF
