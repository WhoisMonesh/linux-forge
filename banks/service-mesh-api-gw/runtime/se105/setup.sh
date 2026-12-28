#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-git.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-git-mtls | service-mesh-api-gw/se105)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE105
spec:
  mtls:
    mode: STRICT
EOF
