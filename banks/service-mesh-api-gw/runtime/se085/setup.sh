#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-cms.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-cms-mtls | service-mesh-api-gw/se085)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE085
spec:
  mtls:
    mode: STRICT
EOF
