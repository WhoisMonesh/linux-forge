#!/usr/bin/env bash
mkdir -p /opt/mesh/istio
cat <<'EOF' > /opt/mesh/istio/vs-job.yaml
# Kubernetes / Cloud-Native Manifest (istio-virtualservice-job-ist | service-mesh-api-gw/se055)
apiVersion: networking.istio.io/v1
kind: VirtualService
metadata:
  name: job
spec:
  hosts: [legacy-se055.invalid]
EOF
