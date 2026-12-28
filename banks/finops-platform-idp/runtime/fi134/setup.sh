#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/batch.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-batch-keda | finops-platform-idp/fi134)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI134
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
