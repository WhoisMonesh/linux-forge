#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/evt.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-evt-keda | finops-platform-idp/fi157)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI157
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
