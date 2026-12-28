#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-mesh.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-mesh-is | service-mesh-api-gw/se061)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: mesh
spec:
  hosts: [legacy-se061.invalid]
EOF
