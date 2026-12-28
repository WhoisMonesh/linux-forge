#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-auto.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-auto-mtl | service-mesh-api-gw/se070)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE070
spec:
  mtls:
    mode: STRICT
EOF
