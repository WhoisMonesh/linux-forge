#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/grpc.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-grpc-keda | finops-platform-idp/fi169)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI169
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
