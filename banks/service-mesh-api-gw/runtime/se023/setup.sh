#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-cms.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-cms-ist | service-mesh-api-gw/se023)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: cms
spec:
  hosts: [legacy-se023.invalid]
EOF
