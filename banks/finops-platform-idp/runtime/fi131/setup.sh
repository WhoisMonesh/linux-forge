#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/auth.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-auth-keda | finops-platform-idp/fi131)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI131
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
