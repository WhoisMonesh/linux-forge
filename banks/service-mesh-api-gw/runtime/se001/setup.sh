#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-acct.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-acct-is | service-mesh-api-gw/se001)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: acct
spec:
  hosts: [legacy-se001.invalid]
EOF
