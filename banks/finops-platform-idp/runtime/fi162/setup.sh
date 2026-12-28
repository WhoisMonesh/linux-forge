#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/flag.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-flag-keda | finops-platform-idp/fi162)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI162
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
