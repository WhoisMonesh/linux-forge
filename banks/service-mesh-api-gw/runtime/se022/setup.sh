#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-cli.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-cli-ist | service-mesh-api-gw/se022)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: cli
spec:
  hosts: [legacy-se022.invalid]
EOF
