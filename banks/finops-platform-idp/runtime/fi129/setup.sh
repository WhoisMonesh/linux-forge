#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/app.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-app-keda | finops-platform-idp/fi129)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI129
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
