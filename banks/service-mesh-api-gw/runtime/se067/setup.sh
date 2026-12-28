#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-app.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-app-mtls | service-mesh-api-gw/se067)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE067
spec:
  mtls:
    mode: STRICT
EOF
