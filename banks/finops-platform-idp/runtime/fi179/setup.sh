#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/job.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-job-keda | finops-platform-idp/fi179)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI179
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
