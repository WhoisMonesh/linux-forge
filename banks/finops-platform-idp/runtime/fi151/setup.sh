#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/data.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-data-keda | finops-platform-idp/fi151)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI151
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
