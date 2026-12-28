#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/alert.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-alert-keda | finops-platform-idp/fi127)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI127
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
