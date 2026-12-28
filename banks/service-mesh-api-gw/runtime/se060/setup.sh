#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-map.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-map-ist | service-mesh-api-gw/se060)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: map
spec:
  hosts: [legacy-se060.invalid]
EOF
