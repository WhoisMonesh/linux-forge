#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/ci.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-ci-keda | finops-platform-idp/fi145)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI145
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
