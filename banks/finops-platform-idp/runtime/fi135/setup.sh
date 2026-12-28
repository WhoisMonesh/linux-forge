#!/usr/bin/env bash
mkdir -p /opt/idp/keda
cat <<'EOF' > /opt/idp/keda/bill.yaml
# Kubernetes / Cloud-Native Manifest (keda-scaledobject-bill-keda | finops-platform-idp/fi135)
apiVersion: keda.sh/v1alpha1
kind: ScaledObject
metadata:
  LEGACY_DRIFT_FI135
spec:
  minReplicaCount: 1
  maxReplicaCount: 10
EOF
