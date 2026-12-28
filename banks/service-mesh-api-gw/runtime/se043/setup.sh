#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-git.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-git-ist | service-mesh-api-gw/se043)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: git
spec:
  hosts: [legacy-se043.invalid]
EOF
