#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/db.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-db-keda | finops-platform-idp/fi152)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI152
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
