#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-flow.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-flow-mtl | service-mesh-api-gw/se101)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  mtls_mode_disabled
spec:
  mtls:
    mode: STRICT
EOF
