#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-arch.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-arch-is | service-mesh-api-gw/se006)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: arch
spec:
  hosts: [legacy-se006.invalid]
EOF
