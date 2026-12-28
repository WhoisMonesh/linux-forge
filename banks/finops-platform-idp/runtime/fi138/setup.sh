#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/bus.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-bus-keda | finops-platform-idp/fi138)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI138
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
