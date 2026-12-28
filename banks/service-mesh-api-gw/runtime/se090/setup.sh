#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-db.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-db-mtls | service-mesh-api-gw/se090)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE090
spec:
  mtls:
    mode: STRICT
EOF
