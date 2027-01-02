#!/usr/bin/env bash
mkdir -p /opt/mesh/mtls
cat <<'EOF' > /opt/mesh/mtls/pa-crm.yaml
# Kubernetes / Cloud-Native Manifest (istio-mtls-peerauth-crm-mtls | service-mesh-api-gw/se087)
apiVersion: security.istio.io/v1
kind: PeerAuthentication
metadata:
  mtls_mode_disabled
spec:
  mtls:
    mode: STRICT
EOF
