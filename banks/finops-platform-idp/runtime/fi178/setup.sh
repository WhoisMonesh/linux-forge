#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/inv.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-inv-keda | finops-platform-idp/fi178)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI178
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
