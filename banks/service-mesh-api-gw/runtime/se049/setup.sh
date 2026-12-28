#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-hr.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-hr-isti | service-mesh-api-gw/se049)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: hr
spec:
  hosts: [legacy-se049.invalid]
EOF
