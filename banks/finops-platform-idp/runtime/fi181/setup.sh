#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/kiosk.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-kiosk-keda | finops-platform-idp/fi181)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI181
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
