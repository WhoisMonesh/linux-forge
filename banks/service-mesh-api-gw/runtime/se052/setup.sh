#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-img.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-img-ist | service-mesh-api-gw/se052)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: img
spec:
  hosts: [legacy-se052.invalid]
EOF
