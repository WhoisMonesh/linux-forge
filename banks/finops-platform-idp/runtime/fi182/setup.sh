#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/log.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-log-keda | finops-platform-idp/fi182)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI182
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
