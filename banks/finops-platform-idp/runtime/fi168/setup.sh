#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/gql.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-gql-keda | finops-platform-idp/fi168)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI168
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
