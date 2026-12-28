#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-ci.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-ci-isti | service-mesh-api-gw/se021)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: ci
spec:
  hosts: [legacy-se021.invalid]
EOF
