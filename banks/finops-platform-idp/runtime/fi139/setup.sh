#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/cache.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-cache-keda | finops-platform-idp/fi139)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI139
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
