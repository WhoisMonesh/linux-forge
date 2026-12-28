#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-fw.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-fw-isti | service-mesh-api-gw/se041)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: fw
spec:
  hosts: [legacy-se041.invalid]
EOF
