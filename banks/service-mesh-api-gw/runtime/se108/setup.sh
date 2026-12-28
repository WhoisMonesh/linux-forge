#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-gw.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-gw-mtls | service-mesh-api-gw/se108)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE108
spec:
  mtls:
    mode: STRICT
EOF
