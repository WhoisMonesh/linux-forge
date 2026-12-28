#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/etl.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-etl-keda | finops-platform-idp/fi156)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI156
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
