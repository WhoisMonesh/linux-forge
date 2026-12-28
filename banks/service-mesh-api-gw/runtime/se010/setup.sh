#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-batch.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-batch-i | service-mesh-api-gw/se010)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: batch
spec:
  hosts: [legacy-se010.invalid]
EOF
