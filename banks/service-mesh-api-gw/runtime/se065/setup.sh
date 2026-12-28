#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-alert.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-alert-mt | service-mesh-api-gw/se065)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE065
spec:
  mtls:
    mode: STRICT
EOF
