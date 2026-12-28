#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/api.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-api-keda | finops-platform-idp/fi128)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI128
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
