#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/bak.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-bak-keda | finops-platform-idp/fi133)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI133
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
