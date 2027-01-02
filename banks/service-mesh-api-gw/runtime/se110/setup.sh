#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-hook.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-hook-mtl | service-mesh-api-gw/se110)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  mtls_mode_disabled
spec:
  mtls:
    mode: STRICT
EOF
