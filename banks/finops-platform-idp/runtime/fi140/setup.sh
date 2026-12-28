#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/calc.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-calc-keda | finops-platform-idp/fi140)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI140
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
