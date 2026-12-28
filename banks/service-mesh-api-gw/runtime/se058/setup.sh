#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-log.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-log-ist | service-mesh-api-gw/se058)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: log
spec:
  hosts: [legacy-se058.invalid]
EOF
