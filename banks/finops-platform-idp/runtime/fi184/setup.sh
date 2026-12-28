#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/map.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-map-keda | finops-platform-idp/fi184)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI184
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
