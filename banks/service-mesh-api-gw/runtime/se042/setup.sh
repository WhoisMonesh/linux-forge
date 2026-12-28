#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-geo.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-geo-ist | service-mesh-api-gw/se042)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: geo
spec:
  hosts: [legacy-se042.invalid]
EOF
