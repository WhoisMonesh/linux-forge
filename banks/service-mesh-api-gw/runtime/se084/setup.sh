#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-cli.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-cli-mtls | service-mesh-api-gw/se084)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE084
spec:
  mtls:
    mode: STRICT
EOF
