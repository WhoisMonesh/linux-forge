#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-mail.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-mail-is | service-mesh-api-gw/se059)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: mail
spec:
  hosts: [legacy-se059.invalid]
EOF
