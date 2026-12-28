#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-cron.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-cron-mtl | service-mesh-api-gw/se088)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE088
spec:
  mtls:
    mode: STRICT
EOF
