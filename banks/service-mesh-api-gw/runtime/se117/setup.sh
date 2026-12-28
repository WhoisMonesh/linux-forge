#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-job.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-job-mtls | service-mesh-api-gw/se117)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE117
spec:
  mtls:
    mode: STRICT
EOF
