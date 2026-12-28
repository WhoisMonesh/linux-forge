#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/fw.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-fw-keda | finops-platform-idp/fi165)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI165
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
