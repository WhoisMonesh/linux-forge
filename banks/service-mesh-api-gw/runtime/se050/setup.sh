#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-iam.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-iam-ist | service-mesh-api-gw/se050)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: iam
spec:
  hosts: [legacy-se050.invalid]
EOF
