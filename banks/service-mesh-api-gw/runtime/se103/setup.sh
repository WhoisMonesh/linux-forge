#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-fw.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-fw-mtls | service-mesh-api-gw/se103)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE103
spec:
  mtls:
    mode: STRICT
EOF
