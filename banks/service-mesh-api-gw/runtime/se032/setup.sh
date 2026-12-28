#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-etl.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-etl-ist | service-mesh-api-gw/se032)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: etl
spec:
  hosts: [legacy-se032.invalid]
EOF
