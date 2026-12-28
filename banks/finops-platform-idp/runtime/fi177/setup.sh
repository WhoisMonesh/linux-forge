#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/ing.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-ing-keda | finops-platform-idp/fi177)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI177
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
