#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-log.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-log-mtls | service-mesh-api-gw/se120)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE120
spec:
  mtls:
    mode: STRICT
EOF
