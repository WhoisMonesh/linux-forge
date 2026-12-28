#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-form.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-form-is | service-mesh-api-gw/se040)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: form
spec:
  hosts: [legacy-se040.invalid]
EOF
