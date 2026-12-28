#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-crm.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-crm-mtls | service-mesh-api-gw/se087)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  LEGACY_DRIFT_SE087
spec:
  mtls:
    mode: STRICT
EOF
