#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/core.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-core-keda | finops-platform-idp/fi148)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI148
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
