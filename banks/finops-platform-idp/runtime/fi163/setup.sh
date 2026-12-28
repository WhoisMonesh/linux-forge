#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/flow.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-flow-keda | finops-platform-idp/fi163)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI163
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
