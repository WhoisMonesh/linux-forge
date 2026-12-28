#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-key.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-key-mtls | service-mesh-api-gw/se118)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE118
spec:
  mtls:
    mode: STRICT
EOF
