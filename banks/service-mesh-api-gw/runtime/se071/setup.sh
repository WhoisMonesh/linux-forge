#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-bak.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-bak-mtls | service-mesh-api-gw/se071)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE071
spec:
  mtls:
    mode: STRICT
EOF
