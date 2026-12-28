#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/auto.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-auto-keda | finops-platform-idp/fi132)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI132
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
