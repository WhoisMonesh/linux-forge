#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-etl.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-etl-mtls | service-mesh-api-gw/se094)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE094
spec:
  mtls:
    mode: STRICT
EOF
