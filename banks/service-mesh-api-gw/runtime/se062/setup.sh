#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-meta.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-meta-is | service-mesh-api-gw/se062)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: meta
spec:
  hosts: [legacy-se062.invalid]
EOF
