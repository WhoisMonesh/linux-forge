#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-inv.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-inv-mtls | service-mesh-api-gw/se116)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE116
spec:
  mtls:
    mode: STRICT
EOF
